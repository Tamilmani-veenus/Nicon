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
  late List<PoRateAmdDetTableModel> UpdateModelList = <PoRateAmdDetTableModel>[];

  List porateAmdDetReadList = <PoRateAmdDetTableModel>[];
  RxList readListdata = [].obs;
  var poRateAmdDetModel = PoRateAmdDetTableModel();
  var porateAmdDetService = PoRateAmdApproval_DetService();

  final RxList<bool> isSGSTEntered = <bool>[].obs;
  final RxList<bool> isIGSTEntered = <bool>[].obs;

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
                    builder: (context) => PORateAmdEntryScreen(heading: MenuName,poId: trId,)));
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
      poRateAmdDetModel.detId = val.id;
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
      poRateAmdDetModel.gstCheck=false;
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
      poRateAmdDetModel.detId = user["detId"];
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
      poRateAmdDetModel.discPer = user["discPer"];
      poRateAmdDetModel.SGSTPercentage = user['SGSTPercentage'];
      poRateAmdDetModel.CGSTPercentage = user['CGSTPercentage'];
      poRateAmdDetModel.IGSTPercentage = user['IGSTPercentage'];
      poRateAmdDetModel.gstCheck = user['gstCheck'] == 1;
      porateAmdDetReadList.add(poRateAmdDetModel);
      readListdata.value = porateAmdDetReadList;
    });
    setTextControllersValue();
  }

  void updateGSTRevised(int index) {
    final sGST = amdS_GSTListController[index].text.trim();
    final cGST = amdC_GSTListController[index].text.trim();
    final iGST = amdI_GSTListController[index].text.trim();

    final isGSTAvailable = sGST.isNotEmpty ||
        cGST.isNotEmpty ||
        iGST.isNotEmpty;

    gstCheckList[index] = isGSTAvailable;
    readListdata[index].gstCheck = isGSTAvailable;
  }

  updateDetTable() async {
    UpdateModelList.clear();
    for (var n = 0; n < readListdata.length; n++) {
      textControllersInitiate();
      poRateAmdDetModel = PoRateAmdDetTableModel();
      poRateAmdDetModel.detId = readListdata[n].detId;
      poRateAmdDetModel.amDetId = readListdata[n].amDetId;
      poRateAmdDetModel.itemId = readListdata[n].itemId;
      poRateAmdDetModel.itemName = readListdata[n].itemName.toString();
      poRateAmdDetModel.scale = readListdata[n].scale;
      poRateAmdDetModel.scaleName = readListdata[n].scaleName.toString();
      poRateAmdDetModel.poRate = readListdata[n].poRate;
      poRateAmdDetModel.SGSTPer = readListdata[n].SGSTPer;
      poRateAmdDetModel.CGSTPer = readListdata[n].CGSTPer;
      poRateAmdDetModel.IGSTPer = readListdata[n].IGSTPer;
      poRateAmdDetModel.AMDRate = double.parse(amdRateListController[n].text != "" ? amdRateListController[n].text : "0");
      poRateAmdDetModel.SGSTPercentage = double.parse(amdS_GSTListController[n].text != "" ? amdS_GSTListController[n].text : "0");
      poRateAmdDetModel.CGSTPercentage = double.parse(amdC_GSTListController[n].text != "" ? amdC_GSTListController[n].text : "0");
      poRateAmdDetModel.IGSTPercentage = double.parse(amdI_GSTListController[n].text != "" ? amdI_GSTListController[n].text : "0");
      poRateAmdDetModel.discPer = double.parse(discPerListController[n].text != "" ? discPerListController[n].text : "0");
      poRateAmdDetModel.gstCheck = gstCheckList[n];
      UpdateModelList.add(poRateAmdDetModel);
    }
    await porateAmdDetService.PoRateAmd_DetTable_Update(UpdateModelList);
  }

  setTextControllersValue() async {
    isSGSTEntered.clear();
    isIGSTEntered.clear();
    gstCheckList.clear();
    for (int i = 0; i < readListdata.length; i++) {
      isSGSTEntered.add(false);
      isIGSTEntered.add(false);
    }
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
      gstCheckList.add(readListdata[index].gstCheck);
      updateGSTRevised(index);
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

  deleteDetTableDatas() async {
    await porateAmdDetService.PoRateAmd_Dettable_delete();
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

  Future<void> getPORateAmdInwImgList(int id) async {
    try {
      final value =
      await PendingListProvider.getPOQty_RateAmdInwImgList(id,"Rate");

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

  Future Save_EntryScreen(BuildContext context,int poId) async {
    await Future.delayed(const Duration(seconds:0));
    String body = poQtyAmdSaveModelToJson(PoQtyAmdSaveModel(
      id: poId,
      amdNo: amdNoController.text,
      amdDate: amdDateControlelr.text,
      amdType: "R",
      inwardType: "P",
      projectId: selectedProjectId.value,
      siteId: selectedSiteId.value,
      purOrdMasId: poRateAmdMasList.value[0].purOrdmasId,
      workOrdMasId: 0,
      inwardId: 0,
      amdStatus: "Y",
      totalAmount: 0,
      remarks: remarksController.text,
      materialPurOrdAmdDetLink: getDetDetails(poId),
    ));
    final list = await PendingListProvider.poQtyAmd_SaveApi(poId,body);
    if (list != null) {
      if(list["success"] == true){
        BaseUtitiles.showToast(list["result"]);
        BaseUtitiles.popMultiple(context, count: 4);
        await pendingListController.getPendingList();
      }
      else {
        BaseUtitiles.showToast(list["message"] ?? 'Something went wrong..');
        BaseUtitiles.popMultiple(context, count: 2);
      }
    }
    else {
      BaseUtitiles.showToast("Something went wrong..");
      BaseUtitiles.popMultiple(context, count: 3);
    }
  }

  List<MaterialPurOrdAmdDetLink>? getDetDetails(poId) {
    getTransferDetList.clear();
    for (int index = 0; index < readListdata.length; index++) {
      var list = MaterialPurOrdAmdDetLink(
        detId: readListdata[index].detId,
        materialPurOrdAmdMasId: poId,
        purOrdDetId: readListdata[index].detId,
        workOrdDetId: 0,
        materialId: readListdata[index].itemId,
        scaleId: readListdata[index].scale,
        addQty: 0,
        lessQty: 0,
        rate: readListdata[index].AMDRate,
        sgstPercentage: readListdata[index].SGSTPercentage,
        cgstPercentage: readListdata[index].CGSTPercentage,
        igstPercentage: readListdata[index].IGSTPercentage,
        discntPercentage: readListdata[index].discPer,
        gstRevised: readListdata[index].gstCheck,
      );
      getTransferDetList.add(list);
    }
    return getTransferDetList.value;
  }
}