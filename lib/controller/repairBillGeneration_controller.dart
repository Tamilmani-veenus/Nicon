import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nicon/controller/billgenerationdirect_controller.dart';
import 'package:nicon/controller/pendinglistcontroller.dart';
import 'package:nicon/controller/projectcontroller.dart';
import 'package:nicon/controller/sitecontroller.dart';
import 'package:nicon/controller/subcontcontroller.dart';
import 'package:nicon/home/menu/repair/repairBillGeneration/repairBillGeneration_EntryScreen.dart';
import 'package:nicon/provider/repairBillGeneration_provider.dart';
import '../models/repairBillSave_model.dart';
import '../provider/common_provider.dart';
import '../utilities/baseutitiles.dart';
import '../utilities/requestconstant.dart';
import 'logincontroller.dart';

class RepairBillGenerationController extends GetxController{

  ProjectController projectController = Get.put(ProjectController());
  SiteController siteController = Get.put(SiteController());
  SubcontractorController subcontractorController =
  Get.put(SubcontractorController());
  BillGenerationDirectController billGenerationDirectController = Get.put(BillGenerationDirectController());
  PendingListController pendingListController = Get.put(PendingListController());
  LoginController loginController = Get.put(LoginController());

  final EntrylistFrDate = TextEditingController();
  final EntrylistToDate = TextEditingController();
  final autoYearWiseNoController = TextEditingController();
  final repairbillentryDateController = TextEditingController();
  final billPaymentWkDateController = TextEditingController();
  final RemarksController = TextEditingController();

  int workid = 0;
  RxInt createdById = 0.obs;
  RxList main_entryList = [].obs;
  RxList repairBill_entryList = [].obs;
  RxList repairBill_workOrdNo = [].obs;
  RxList bill_editListApiDatas = [].obs;

  RxList<RepairWorkQtydetLink> getDetList = <RepairWorkQtydetLink>[].obs;
  RxList<RepairBillAddLessSetupLink> getDetAddLessList =
      <RepairBillAddLessSetupLink>[].obs;

  RxString saveButton=RequestConstant.SUBMIT.obs;


  Future RepairBill_EntryList() async {
    repairBill_entryList.value=[];
    main_entryList.value=[];
    final value = await RepairBillGenerationProvider.getRepairBillEntry_List(
        EntrylistFrDate.text,
        EntrylistToDate.text);
    if (value != null) {
      if(value.success==true){
        if(value.result!.isNotEmpty){
          repairBill_entryList.value = value.result!;
          main_entryList.value = value.result!;

        }
        else {
          BaseUtitiles.showToast(RequestConstant.NORECORD_FOUND);
        }
      }else {
        BaseUtitiles.showToast(value.message ?? 'Something went wrong..');
      }
    } else {
      BaseUtitiles.showToast("Something Went Wrong...");
    }
  }

  Future getRepairBillWorkOrderNoList() async {
    repairBill_workOrdNo.value = [];
    var response = await RepairBillGenerationProvider.getRepairBillWorkOrdNo(
        projectController.selectedProjectId.value,siteController.selectedsiteId.value,subcontractorController.selectedSupplierId.value);
    if (response != null) {
      if (response["success"] == true) {
        if (response["result"]!.isNotEmpty) {
          repairBill_workOrdNo.value = response["result"];
        } else {
          BaseUtitiles.showToast('No Data Found');
        }
      } else {
        BaseUtitiles.showToast(response["message"] ?? 'Something went wrong..');
      }
    } else {
      BaseUtitiles.showToast("Something went wrong..");
    }
  }

  Future getWorkOrderList(name) async {
    billGenerationDirectController.bill_editListApiDatas.value.clear();
    final value = await RepairBillGenerationProvider.getWorkOrderList(
        subcontractorController.selectedWorkOrderId.value,
        );
    if (value != null) {
      if (value.success == true) {
        if (value.result?.repairWorkOrderDetlink?.isNotEmpty == true) {
          await billGenerationDirectController.billgen_itemlistTable_Delete();
          billGenerationDirectController.ItemGetTableListdata.value.clear();

          await billGenerationDirectController.billgen_DeleteApiRows();

          billGenerationDirectController.bill_editListApiDatas.value = value.result!.repairWorkOrderDetlink!;

          await billGenerationDirectController.billgen_EditTable_SaveTable(name);

          await billGenerationDirectController.getItemlistTablesDatas();

        } else {
          BaseUtitiles.showToast(RequestConstant.NORECORD_FOUND);
        }
      } else {
        BaseUtitiles.showToast(value.message ?? 'Something went wrong..');
      }
    } else {
      BaseUtitiles.showToast("Something Went Wrong...");
    }
  }

  clearDatas() {
    saveButton.value = RequestConstant.SUBMIT;
    workid = 0;
    projectController.projectname.text = "--Select--";
    projectController.selectedProjectId.value = 0;
    subcontractorController.Subcontractorname.text = "--Select--";
    subcontractorController.selectedSubcontId.value = 0;
    RemarksController.clear();
    repairbillentryDateController.text = BaseUtitiles.initiateCurrentDateFormat();
    billPaymentWkDateController.text = BaseUtitiles.initiateCurrentDateFormat();
    siteController.selectedsiteId = 0.obs;
    siteController.selectedsitedropdownName = "--Select--".obs;
    siteController.getSiteDropdownvalue.value.clear();
    siteController.Sitename.text = RequestConstant.SELECT;
    siteController.siteDropdownName.clear();
    billGenerationDirectController.billgen_itemlistTable_Delete();
    billGenerationDirectController.ItemGetTableListdata.value.clear();
    billGenerationDirectController.billamount.text = "0.0";
    billGenerationDirectController.Creditamt.text = "0.0";
    billGenerationDirectController.Debitamt.text = "0.0";
    billGenerationDirectController.CreditRemarksController.text = "-";
    billGenerationDirectController.DebitRemarksController.text = "-";
    billGenerationDirectController.Roundoff.text = "0";
    billGenerationDirectController.netpayamt.text = "0.0";
  }

  Future SaveButton_DeductionScreen(
      BuildContext context, int id, int workOrderId) async {
    getDetList.value.clear();
    await Future.delayed(const Duration(seconds: 0));
    String body = repairBillSaveResToJson(RepairBillSaveRes(
      id: id != 0 ? id : 0,
      workNo: autoYearWiseNoController.text,
      workDate: repairbillentryDateController.text,
      entryType: "R",
      projectId: projectController.selectedProjectId.value,
      siteId: siteController.selectedsiteId.value,
      supplierId: subcontractorController.selectedSupplierId.value,
      workOrderId: subcontractorController.selectedWorkOrderId.value,
      remarks: RemarksController.text,
      roundOff: double.tryParse(billGenerationDirectController.Roundoff.text) ?? 0.0,
      billAmount: double.tryParse(billGenerationDirectController.billamount.text)?? 0.0,
      netBillAmount: double.tryParse(billGenerationDirectController.netBillAmt.text)?? 0.0,
      netPayAmount: double.tryParse(billGenerationDirectController.netpayamt.text)?? 0.0,
      debitAmount: double.tryParse(billGenerationDirectController.Debitamt.text)?? 0.0,
      creditAmount: double.tryParse(billGenerationDirectController.Creditamt.text)?? 0.0,
      debitRemarks: billGenerationDirectController.DebitRemarksController.text,
      creditRemarks: billGenerationDirectController.CreditRemarksController.text,
      finalBillAmount: double.tryParse(billGenerationDirectController.finalBillAmt.text)?? 0.0,
      paymentDate: billPaymentWkDateController.text,
      createdBy:  saveButton.value == RequestConstant.SUBMIT?int.parse(loginController.EmpId()):createdById.value,
      // createdDt: BaseUtitiles().convertToUtcIso(billentryDateController.text),
      verifyStatus: saveButton.value == RequestConstant.VERIFY ||
          saveButton.value == RequestConstant.APPROVAL
          ? "Y"
          : "N",
      approveStatus: saveButton.value == RequestConstant.APPROVAL ? "Y" : "N",
      repairWorkQtydetLink: getNmrBillDet(id),
      repairBillAddLessSetupLink:
      getNmrBillDetAddLess(id, autoYearWiseNoController.text),
    ));
    final decodedJson = jsonDecode(body);

    const JsonEncoder encoder = JsonEncoder.withIndent('  ');
    final prettyJson = encoder.convert(decodedJson);

    debugPrint(prettyJson, wrapWidth: 1024);

    final list = await RepairBillGenerationProvider.SaveSubContScreenEntryAPI(
        body, id, context);

    if (list != null) {
      if (list["success"] == true) {
        clearDatas();
        BaseUtitiles.showToast(list["message"]);
        if (saveButton.value == RequestConstant.VERIFY ||
            saveButton.value == RequestConstant.APPROVAL) {
          await pendingListController.getPendingList();
        } else {
          await RepairBill_EntryList();
          billGenerationDirectController.billgen_itemlistTable_Delete();
        }
        BaseUtitiles.popMultiple(context, count: 5);
      } else {
        BaseUtitiles.showToast(list["message"] ?? 'Something went wrong..');
        BaseUtitiles.popMultiple(context, count: 2);
      }
    } else {
      BaseUtitiles.showToast("Something went wrong..");
      BaseUtitiles.popMultiple(context, count: 2);
    }
  }

  List<RepairWorkQtydetLink>? getNmrBillDet(id) {
    getDetList.value.clear();
    billGenerationDirectController.ItemGetTableListdata.value.forEach((element) {
      print("XXXXXXXXXXXXXXX...${element.unitId}");
      var list = RepairWorkQtydetLink(
        id: saveButton.value == RequestConstant.SUBMIT ? 0 : element.reqDetId,
        repairWorkQtyMasId: id != 0 ? id : 0,
        itemDescription: element.Name.toString(),
        unit: element.unitId,
        scaleName: element.unit.toString(),
        qty: element.qty,
        rate: element.rate,
        amount: element.amount,
      );
      getDetList.value.add(list);
    });
    return getDetList.value;
  }

  List<RepairBillAddLessSetupLink>? getNmrBillDetAddLess(int id, workNo) {
    getDetAddLessList.value.clear();
    billGenerationDirectController.directBillGen_ItemReadList.value.forEach((element) {
      if (element.percentValue! > 0) {
        var list = RepairBillAddLessSetupLink(
          id: element.reqDetId,
          repairWorkQtyMasId: id,
          addLessId: element.addLessId,
          percentValue: element.percentValue,
          workNo: workNo,
          amount: element.amount,
        );
        getDetAddLessList.value.add(list);
      }
    });
    return getDetAddLessList.value;
  }

  Future repairBillEntryList_EditApi(int workid, String MenuName, BuildContext context, Url,bool checksts) async {
    bill_editListApiDatas.value = [];
    await ClickUtils.run(() async {
      final value =
      await RepairBillGenerationProvider.repairBill_entryList_editAPI(workid,checksts);
      if (value != null) {
        if (value.success == true) {
          bill_editListApiDatas.value = [value.result];
          if (bill_editListApiDatas.isNotEmpty) {
            if (Url == "Verify") {
              saveButton.value = RequestConstant.VERIFY;
            } else if (Url == "Approve") {
              saveButton.value = RequestConstant.APPROVAL;
            } else {
              saveButton.value = RequestConstant.RESUBMIT;
            }
            await billGenerationDirectController.billgen_DeleteApiRows();
            await billGenerationDirectController.billgen_EditTable_SaveTable("Repair Edit",list: bill_editListApiDatas.value);
            await billGenerationDirectController.getItemlistTablesDatas();
            await Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) => RepairBillGenerationEntryScreen(heading: MenuName,)),
            );
          } else {
            BaseUtitiles.showToast(RequestConstant.NORECORD_FOUND);
          }
        } else {
          BaseUtitiles.showToast(value.message ?? 'Something went wrong..');
        }
      } else {
        BaseUtitiles.showToast("Something Went Wrong...");
      }
    });
  }



  Future<bool> EntryList_DeleteApi(int WorkId,status) async {
    return RepairBillGenerationProvider.entryList_deleteAPI(WorkId,status);
  }


  Future DeleteAlert(BuildContext context, int index,status ) async {
    return await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Alert!'),
        content: Text('Do you want to Delete?'),
        actions: [
          Container(
            margin: EdgeInsets.only(left: 20, right: 20),
            child: IntrinsicHeight(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text("Cancel",
                            style: TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                                fontSize: RequestConstant.Lable_Font_SIZE))),
                  ),
                  VerticalDivider(
                    color: Colors.grey.shade400, //color of divider
                    width: 5, //width space of divider
                    thickness: 2, //thickness of divier line
                    indent: 15, //Spacing at the top of divider.
                    endIndent: 15, //Spacing at the bottom of divider.
                  ),
                  Expanded(
                    child: TextButton(
                        onPressed: () async {
                          bool result = await EntryList_DeleteApi(
                              repairBill_entryList[index].id,status);
                          if (result) {
                            repairBill_entryList.removeAt(index);
                            Navigator.of(context).pop();
                          } else {
                            Navigator.of(context).pop();
                          }
                        },
                        child: Text("Delete",
                            style: TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                                fontSize: RequestConstant.Lable_Font_SIZE))),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

}