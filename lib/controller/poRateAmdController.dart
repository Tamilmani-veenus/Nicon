import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nicon/controller/pendinglistcontroller.dart';
import 'package:nicon/provider/pendinglist_provider.dart';
import '../db_model/poRateAmdApproval_model.dart';
import '../db_services/poRateAmdApproval_service.dart';
import '../home/pending_list/poQtyAmdApproval.dart';
import '../home/pending_list/poRateAmdApproval.dart';
import '../models/poQtyAmdSaveModel.dart';
import '../utilities/baseutitiles.dart';
import '../utilities/requestconstant.dart';

class PoRateAmdController extends GetxController{

  PendingListController pendingListController = Get.put(PendingListController());

  final amdNoController = TextEditingController();
  final amdTypeController = TextEditingController();
  final amdDateControlelr = TextEditingController();
  final projectController = TextEditingController();
  final siteController = TextEditingController();
  final supplierController = TextEditingController();
  final poNoController = TextEditingController();
  final poDateController = TextEditingController();
  final remarksController = TextEditingController();

  RxInt poId =0.obs;
  RxInt selectedProjectId = 0.obs;
  RxInt selectedSiteId = 0.obs;

  RxList poRateAmdMasList = [].obs;
  RxList poRateAmdDetList = [].obs;
  RxList poQtyAmdInwList = [].obs;

  List<TextEditingController> s_GSTListController = [];
  List<TextEditingController> c_GSTListController = [];
  List<TextEditingController> i_GSTListController = [];
  List<TextEditingController> amdRateListController = [];
  List<TextEditingController> discPerListController = [];
  List<TextEditingController> amdS_GSTListController = [];
  List<TextEditingController> amdC_GSTListController = [];
  List<TextEditingController> amdI_GSTListController = [];
  List<TextEditingController> poRateListController = [];
  List<bool> gstCheckList = [];

  RxList<MaterialPurOrdAmdDetLink> getTransferDetList = <MaterialPurOrdAmdDetLink>[].obs;

  late List<PoRateAmdDetTableModel> poRateAmdDetModelList = <PoRateAmdDetTableModel>[];
  List porateAmdDetReadList = <PoRateAmdDetTableModel>[];
  RxList readListdata = [].obs;
  var poRateAmdDetModel = PoRateAmdDetTableModel();
  var porateAmdDetService = PoRateAmdApproval_DetService();


  final RxMap<int, List<String>> inwardImageMap =
      <int, List<String>>{}.obs;

  RxString saveButton = RequestConstant.SUBMIT.obs;

  Future getPoRateAmdMas(trId,String MenuName, BuildContext context,int pono) async {
    poRateAmdMasList.value = [];
    await ClickUtils.run(() async {
      final value =
      await PendingListProvider.getPoRateAmdApproval(trId,pono);
      if (value != null) {
        if (value.success == true) {
          if (value.result!.isNotEmpty) {
            poRateAmdMasList.value = value.result!;
            saveButton.value = RequestConstant.APPROVAL;
            await getPoRateAmdDet(trId);
            FocusScope.of(context).unfocus();
            await Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => PORateAmdEntryScreen(heading: MenuName)));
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

  Future getPoRateAmdDet(trId) async {
    poRateAmdDetList.value = [];
    await ClickUtils.run(() async {
      final value =
      await PendingListProvider.getPoRateAmdDetApproval(trId);
      if (value != null) {
        if (value.success == true) {
          if (value.result!.isNotEmpty) {
            poRateAmdDetList.value = value.result!;
            await SaveDetTable();
            await getDetTablesDatas();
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

  Future SaveDetTable() async {
    poRateAmdDetModelList.clear();
    poRateAmdDetList.forEach((val) {
      poRateAmdDetModel = PoRateAmdDetTableModel();
      poRateAmdDetModel.amDetId = val.amdDetId;
      poRateAmdDetModel.itemId = val.itemid;
      poRateAmdDetModel.itemName = val.itemname.toString();
      poRateAmdDetModel.scale = val.unit;
      poRateAmdDetModel.scaleName = val.scaleName;
      poRateAmdDetModel.poRate = val.poRate;
      poRateAmdDetModel.SGSTPer=val.sgstPer;
      poRateAmdDetModel.CGSTPer=val.cgstPer;
      poRateAmdDetModel.IGSTPer=val.igstPer;
      poRateAmdDetModel.SGSTPercentage=val.sgstPercentage;
      poRateAmdDetModel.CGSTPercentage=val.cgstPercentage;
      poRateAmdDetModel.IGSTPercentage=val.igstPercentage;
      poRateAmdDetModel.AMDRate=val.amdRate;
      poRateAmdDetModel.discPer=0.0;
      poRateAmdDetModel.gstCheck=val.gstChk;

      poRateAmdDetModelList.add(poRateAmdDetModel);
    });
    var savedatas = await porateAmdDetService.PoRateAmd_DetTable_Save(poRateAmdDetModelList);
    return  savedatas;
  }

  Future getDetTablesDatas() async {
    porateAmdDetReadList=[];
    readListdata.value=[];
    var datas = await porateAmdDetService.PoRateAmd_DetTable_readAll();
    porateAmdDetReadList = <PoRateAmdDetTableModel>[];
    datas.forEach((user) {
      poRateAmdDetModel = PoRateAmdDetTableModel();
      poRateAmdDetModel.amDetId = user['amDetId'];
      poRateAmdDetModel.itemId = user['itemId'];
      poRateAmdDetModel.itemName = user['itemName'];
      poRateAmdDetModel.scale = user['scale'];
      poRateAmdDetModel.scaleName = user['scaleName'];
      poRateAmdDetModel.poRate = user['poRate'];
      poRateAmdDetModel.SGSTPer = user['SGSTPer'];
      poRateAmdDetModel.CGSTPer = user['CGSTPer'];
      poRateAmdDetModel.IGSTPer = user['IGSTPer'];
      poRateAmdDetModel.AMDRate = user['AMDRate'];
      poRateAmdDetModel.SGSTPercentage = user['SGSTPercentage'];
      poRateAmdDetModel.CGSTPercentage = user['CGSTPercentage'];
      poRateAmdDetModel.IGSTPercentage = user['IGSTPercentage'];
      // poRateAmdDetModel.SitChk = user['SitChk'];
      porateAmdDetReadList.add(poRateAmdDetModel);
      readListdata.value = porateAmdDetReadList;
    });
    setTextControllersValue();
  }

  setTextControllersValue() async {
    for (var index = 0; index < readListdata.length; index++) {
      textControllersInitiate();
      poRateListController[index].text = readListdata[index].poRate.toString();
      s_GSTListController[index].text = readListdata[index].SGSTPer.toString();
      c_GSTListController[index].text = readListdata[index].CGSTPer.toString();
      i_GSTListController[index].text = readListdata[index].IGSTPer.toString();
      amdRateListController[index].text = readListdata[index].AMDRate.toString();
      amdS_GSTListController[index].text = readListdata[index].SGSTPercentage.toString();
      amdC_GSTListController[index].text = readListdata[index].CGSTPercentage.toString();
      amdI_GSTListController[index].text = readListdata[index].IGSTPercentage.toString();
      discPerListController[index].text = readListdata[index].IGSTPercentage.toString();
    }
  }

  textControllersInitiate() {
    poRateListController.add(TextEditingController());
    i_GSTListController.add(TextEditingController());
    s_GSTListController.add(TextEditingController());
    amdRateListController.add(TextEditingController());
    amdS_GSTListController.add(TextEditingController());
    amdC_GSTListController.add(TextEditingController());
    amdI_GSTListController.add(TextEditingController());
    discPerListController.add(TextEditingController());
    c_GSTListController.add(TextEditingController());
  }

  Future getPoQtyAmdInwList(poMasId,poDetId,mId) async {
    poQtyAmdInwList.value = [];
    await ClickUtils.run(() async {
      final value =
      await PendingListProvider.getPoQtyAmdInwList(poMasId,poDetId,mId);
      if (value != null) {
        if (value.success == true) {
          if (value.result!.isNotEmpty) {
            poQtyAmdInwList.value = value.result!;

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

  Future<void> getPOQtyAmdInwImgList(int id) async {
    try {
      final value =
      await PendingListProvider.getPOQtyAmdInwImgList(id);

      if (value != null && value.isNotEmpty) {
        inwardImageMap[id] = List<String>.from(
          value.map((e) => e['url'].toString()),
        );
      } else {
        inwardImageMap[id] = [];
      }
    } catch (e) {
      print("Image Error: $e");
      inwardImageMap[id] = [];
    }
  }

  // Future Save_EntryScreen(BuildContext context,int poId) async {
  //   await Future.delayed(const Duration(seconds:0));
  //   String body = poQtyAmdSaveModelToJson(PoQtyAmdSaveModel(
  //     id: poId,
  //     amdNo: amdNoController.text,
  //     amdDate: amdDateControlelr.text,
  //     amdType: poQtyAmdMasList.value[0].amdType.toString().trim(),
  //     inwardType: poQtyAmdMasList.value[0].inwardType.toString().trim(),
  //     projectId: selectedProjectId.value,
  //     siteId: selectedSiteId.value,
  //     purOrdMasId: poQtyAmdMasList.value[0].purOrdMasId,
  //     workOrdMasId: poQtyAmdMasList.value[0].workOrdMasId,
  //     inwardId: poQtyAmdMasList.value[0].inwardId,
  //     amdStatus: "Y",
  //     totalAmount: 0,
  //     remarks: remarksController.text,
  //     materialPurOrdAmdDetLink: getDetDetails(poId),
  //   ));
  //   final list = await PendingListProvider.poQtyAmd_SaveApi(poId,body);
  //   if (list != null) {
  //     if(list["success"] == true){
  //       BaseUtitiles.showToast(list["result"]);
  //       BaseUtitiles.popMultiple(context, count: 4);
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
  // List<MaterialPurOrdAmdDetLink>? getDetDetails(poId) {
  //   getTransferDetList.clear();
  //   for (int index = 0; index < poQtyAmdDetList.length; index++) {
  //     var list = MaterialPurOrdAmdDetLink(
  //       id: poId,
  //       materialPurOrdAmdMasId: poId,
  //       purOrdDetId: poQtyAmdDetList[index].purOrdDetId,
  //       workOrdDetId: poQtyAmdDetList[index].workOrdDetId,
  //       materialId: poQtyAmdDetList[index].materialid,
  //       scaleId: poQtyAmdDetList[index].scale,
  //       addQty: poQtyAmdDetList[index].adDqty,
  //       lessQty: poQtyAmdDetList[index].lesSqty,
  //       rate: poQtyAmdDetList[index].rate,
  //       sgstPercentage: poQtyAmdDetList[index].sgstPercentage,
  //       cgstPercentage: poQtyAmdDetList[index].cgstPercentage,
  //       igstPercentage: poQtyAmdDetList[index].igstPercentage,
  //       discntPercentage: poQtyAmdDetList[index].discntPercentage,
  //       gstRevised: poQtyAmdDetList[index].gstRevised,
  //     );
  //     getTransferDetList.add(list);
  //   }
  //   return getTransferDetList.value;
  // }
}