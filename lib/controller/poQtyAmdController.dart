import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nicon/controller/pendinglistcontroller.dart';
import 'package:nicon/provider/pendinglist_provider.dart';
import '../home/pending_list/poQtyAmdApproval.dart';
import '../models/poQtyAmdSaveModel.dart';
import '../utilities/baseutitiles.dart';
import '../utilities/requestconstant.dart';

class PoQtyAmdController extends GetxController{

  PendingListController pendingListController = Get.put(PendingListController());

  final amdNoController = TextEditingController();
  final amdTypeController = TextEditingController();
  final amdDateControlelr = TextEditingController();
  final projectController = TextEditingController();
  final siteController = TextEditingController();
  final supplierController = TextEditingController();
  final poNoController = TextEditingController();
  final poDateController = TextEditingController();

  RxInt poId =0.obs;

  RxList poQtyAmdMasList = [].obs;
  RxList poQtyAmdDetList = [].obs;
  RxList poQtyAmdInwList = [].obs;


  RxString saveButton = RequestConstant.SUBMIT.obs;

  Future getPoQtyAmdMas(trId,String MenuName, BuildContext context,String against) async {
    poQtyAmdMasList.value = [];
    await ClickUtils.run(() async {
      final value =
      await PendingListProvider.getPoQtyAmdApproval(trId);
      if (value != null) {
        if (value.success == true) {
          if (value.result!.isNotEmpty) {
            poQtyAmdMasList.value = value.result!;
            saveButton.value = RequestConstant.APPROVAL;
            await getPoQtyAmdDet(trId);
            FocusScope.of(context).unfocus();
            await Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => POQtyAmdEntryScreen(heading: MenuName,againstType: against,)));
          } else {
            BaseUtitiles.showToast("No Data Found");
          }
        } else {
          BaseUtitiles.showToast(value.message ?? 'Something went wrong..');
        }
      } else {
        BaseUtitiles.showToast(RequestConstant.SOMETHINGWENT_WRONG);
      }
    });
  }

  Future getPoQtyAmdDet(trId) async {
    poQtyAmdDetList.value = [];
    await ClickUtils.run(() async {
      final value =
      await PendingListProvider.getPoQtyAmdDetApproval(trId);
      if (value != null) {
        if (value.success == true) {
          if (value.result!.isNotEmpty) {
            poQtyAmdDetList.value = value.result!;

          } else {
            BaseUtitiles.showToast("No Data Found");
          }
        } else {
          BaseUtitiles.showToast(value.message ?? 'Something went wrong..');
        }
      } else {
        BaseUtitiles.showToast(RequestConstant.SOMETHINGWENT_WRONG);
      }
    });
  }

  Future getPoQtyAmdInwList(trId) async {
    poQtyAmdInwList.value = [];
    await ClickUtils.run(() async {
      // final value =
      // await PendingListProvider.getPoQtyAmdInwList(trId);
      // if (value != null) {
      //   if (value.success == true) {
      //     if (value.result!.isNotEmpty) {
      //       poQtyAmdInwList.value = value.result!;
      //
      //     } else {
      //       BaseUtitiles.showToast("No Data Found");
      //     }
      //   } else {
      //     BaseUtitiles.showToast(value.message ?? 'Something went wrong..');
      //   }
      // } else {
      //   BaseUtitiles.showToast(RequestConstant.SOMETHINGWENT_WRONG);
      // }
    });
  }

  // Future Save_EntryScreen(BuildContext context,int transferId) async {
  //   poQtyAmdDetList.value.clear();
  //   await Future.delayed(const Duration(seconds:0));
  //   String body = poQtyAmdSaveModelToJson(PoQtyAmdSaveModel(
  //     id: 0,
  //     amdNo: amdNoController.text,
  //     amdDate: amdDateControlelr.text,
  //     amdType: amdTypeController.text,
  //     inwardType: frProjectID.value,
  //     projectId: toProjectId,
  //     siteId: fromsiteController.selectedsiteId.value,
  //     createdBy: int.tryParse(loginController.EmpId()),
  //     createdDt: BaseUtitiles().convertToUtcIso(entryDateController.text),
  //     purOrdMasId: transNoController.text,
  //     amdStatus: ,
  //     approveBy: ,
  //     remarks: "",
  //     materialPurOrdAmdDetLink: getTransferDetList.value.isEmpty ? getDetDetails(transferId): getTransferDetList.value,
  //   ));
  //   final list = await PendingListProvider.transferACk_SaveApi(body);
  //   if (list != null) {
  //     if(list["success"] == true){
  //       BaseUtitiles.showToast(list["message"]);
  //       BaseUtitiles.popMultiple(context, count: 3);
  //       await pendingListController.getPendingList();
  //     }
  //     else {
  //       BaseUtitiles.showToast(list["message"] ?? 'Something went wrong..');
  //       BaseUtitiles.popMultiple(context, count: 2);
  //     }
  //   }
  //   else {
  //     BaseUtitiles.showToast("Something went wrong..");
  //     BaseUtitiles.popMultiple(context, count: 3);
  //   }
  // }
  //
  // List<MaterialPurOrdAmdDetLink>? getDetDetails(transferId) {
  //   for (int index = 0; index < poQtyAmdDetList.length; index++) {
  //     var list = MaterialPurOrdAmdDetLink(
  //         id: readListdata[index].transferDetId,
  //         materialPurOrdAmdMasId: transferId,
  //         purOrdDetId: readListdata[index].materialId,
  //         materialId: readListdata[index].ackQty,
  //         scaleId: readListdata[index].detRemarks,
  //         addQty: readListdata[index].ackQty,
  //         lessQty: "",
  //     );
  //     getTransferDetList.add(list);
  //   }
  //   return getTransferDetList.value;
  // }

}