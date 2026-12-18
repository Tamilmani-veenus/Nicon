import 'dart:io';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:get_storage/get_storage.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import '../commonpopup/material_addqty_alert.dart';
import '../controller/pendinglistcontroller.dart';
import '../controller/projectcontroller.dart';
import '../controller/sitecontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../db_model/materiallist_model.dart';
import '../db_services/materiallist_service.dart';
import '../home/menu/materials/mrn_request(indent)/materials_add.dart';
import '../home/menu/materials/mrn_request(indent)/mrnrequest_entry.dart';
import '../home/menu/materials/mrn_request(indent)/mrnrequest_list.dart';
import '../home/menu/voicetotext.dart';
import '../home/pending_list/pending_list.dart';
import '../models/materialintentsave_model.dart';
import '../models/mrnrq_addmat_resmodel.dart';
import '../provider/common_provider.dart';
import '../provider/mrn_request_indent_provider.dart';
import '../utilities/apiconstant.dart';
import '../utilities/baseutitiles.dart';
import '../utilities/requestconstant.dart';
import 'logincontroller.dart';
import 'man_power_controller.dart';

class MRN_Request_Controller extends GetxController {
  final MrnEntrylistFrDate = TextEditingController();
  final MrnEntrylistToDate = TextEditingController();
  final autoYearWiseNoController = TextEditingController();
  final RemarksController = TextEditingController();
  final RequestDateController = TextEditingController();
  final DuedateController = TextEditingController();
  final preparedbyController = TextEditingController();
  final ReqTypeController = TextEditingController();
  final MrnTypeController = TextEditingController();
  final subHeadController = TextEditingController();
  final SalesOrderNoController = TextEditingController();

  RxString ReqType = "".obs;
  RxString MrnType = "".obs;
  int checklist = 0;
  RxInt subHeadId = 0.obs;
  bool quaCheck = false;
  bool willPop = false;

  late List<Materiallist> materialTableList = <Materiallist>[];
  late List<Materiallist> updateListDatas = <Materiallist>[];
  late List<Materiallist> deleteModelList = <Materiallist>[];
  RxList<MMatReqMasLink> getRequestDetList = <MMatReqMasLink>[].obs;
  RxList<MrnReqAddMaterialResmodel> addmaterialQtylist =
      <MrnReqAddMaterialResmodel>[].obs;

  List<TextEditingController> Itemlist_qtyControllers = [];
  List<TextEditingController> Addwork_materialidControllers = [];
  List<TextEditingController> Addwork_materialnameControllers = [];
  List<TextEditingController> Addwork_scaleControllers = [];
  List<TextEditingController> Addwork_qtyControllers = [];
  List<TextEditingController> AddApprox_daysControllers = [];
  List<TextEditingController> Addwork_descControllers = [];
  List<TextEditingController> Addwork_remarksControllers = [];

  RxList list = [].obs;

  LoginController loginController = Get.put(LoginController());
  ProjectController projectController = Get.put(ProjectController());

  PendingListController pendingListController =
      Get.put(PendingListController());
  SiteController siteController = Get.put(SiteController());
  ManPowerController manPowerController=Get.put(ManPowerController());
  RxInt selectedMaterialId = 0.obs;
  RxString selectedMaterialName = "".obs;
  RxList Material_itemview_GetDbList = [].obs;
  late List<bool> isChecked;
  RxString saveButton = RequestConstant.SUBMIT.obs;

  RxList getmaterialvalue = [].obs;
  RxList MrnReqEtyList = [].obs;
  RxList mainEtyList = [].obs;
  RxList subHeadList = [].obs;
  RxList StoreList = [].obs;
  RxList Material_EditListApiValue = [].obs;
  RxList pendingAllDatasList = [].obs;
  RxList checkApprovalLevelData = [].obs;
  RxList appTypeList = [].obs;
  RxList salesOrderNoList = [].obs;
  RxList salesOrderNoDetList = [].obs;

  RxInt selectedsalesOrdNoId = 0.obs;
  late List<bool> check;
  int reqId = 0;

  final AudioRecorder audioRecorder = AudioRecorder();

  String? recordedAudioPath;

  bool _isListening = false;
  bool _isTranslating = false;

  bool get isListening => _isListening;
  bool get isTranslating => _isTranslating;

  RxBool activeType = false.obs;
  RxBool balQtyForProAndSite = false.obs;


  var materialTableModel = Materiallist();
  var materiallistService = MateriallistService();

  bool get isSubmit => saveButton.value == RequestConstant.SUBMIT;
  bool get isVerify => saveButton.value == RequestConstant.VERIFY;
  bool get isResubmit => saveButton.value == RequestConstant.RESUBMIT;


  Future<void> startRecording() async {
    final hasPermission = await audioRecorder.hasPermission();

    if (!hasPermission) {
      throw Exception('Microphone permission denied');
    }

    final directory = await getTemporaryDirectory();

    recordedAudioPath =
    '${directory.path}/sarvam_audio.wav';

    await audioRecorder.start(
      const RecordConfig(
        encoder: AudioEncoder.wav,
        sampleRate: 16000,
        numChannels: 1,
      ),
      path: recordedAudioPath!,
    );
  }

  Future<String?> stopRecording() async {
    return await audioRecorder.stop();
  }

  Future<void> startVoiceToTextTranslation() async {

    // START RECORDING
    if (!_isListening) {
      try {
        await startRecording();

        _isListening = true;
        update();

      } catch (e) {
        print('Recording Error: $e');
      }

      return;
    }

    // STOP RECORDING
    _isListening = false;
    _isTranslating = true;
    update();

    try {
      final audioPath = await stopRecording();

      if (audioPath == null ||
          !await File(audioPath).exists()) {
        throw Exception('Audio file not found');
      }

      // SEND AUDIO TO SARVAM
      final result =
      await SarvamSpeechService.convertSpeech(
        audioPath: audioPath,
        mode: 'translate',
      );

      // DISPLAY TRANSLATED TEXT
      RemarksController.text = result;

      print('Sarvam English Translation: $result');

    } catch (e) {
      print('Sarvam Translation Error: $e');

    } finally {
      _isTranslating = false;
      update();
    }
  }


  Future getMrn_Req_EntryList() async {
    mainEtyList.value.clear();
    MrnReqEtyList.value.clear();
    var response = await Mrn_Req_provider.getmrnreqEntry_List(
        MrnEntrylistFrDate.text, MrnEntrylistToDate.text);
    if (response != null) {
      if (response.success == true) {
        if (response.result!.isNotEmpty) {
          mainEtyList.assignAll(response.result!);
          MrnReqEtyList.assignAll(response.result!);
        } else {
          BaseUtitiles.showToast("No Data Found");
        }
      } else {
        BaseUtitiles.showToast(response.message ?? "Something went wrong..");
      }
    } else {
      BaseUtitiles.showToast("Something went wrong..");
    }
  }

  Future getSubHeadList() async {
    subHeadList.value=[];
    var response = await Mrn_Req_provider.getSubHeadAPIList(ReqType.value=="CP");
    if (response != null) {
      if (response["success"] == true) {
        if (response["result"].isNotEmpty) {
          subHeadList.assignAll(response["result"]);
        } else {
          BaseUtitiles.showToast("No Data Found");
        }
      } else {
        BaseUtitiles.showToast(response["message"] ?? "Something went wrong..");
      }
    } else {
      BaseUtitiles.showToast("Something went wrong..");
    }
  }

  Future getMaterialList(BuildContext context, String requestType, projectId, siteId,{type}) async {
    getmaterialvalue.value.clear();
    await ClickUtils.run(() async {
      final value = await CommonProvider.getmaterial(
          requestType == "CP", projectId, siteId,type:type);
      if (value != null) {
        if (value.success == true) {
          if (value.result!.isNotEmpty) {
            getmaterialvalue.value = value.result!;
            await Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => Materials_Add(
                      list: getmaterialvalue.value,
                    )));
          } else {
            BaseUtitiles.showToast('No Data Found');
          }
        } else {
          BaseUtitiles.showToast(value.message ?? 'Something went wrong..');
        }
      } else {
        BaseUtitiles.showToast('Something went wrong..');
      }
    });
  }

  Future getSalesOrderNoList() async {
    salesOrderNoList.value = [];
    var response = await CommonProvider.getSalesOrderNoList(projectController.selectedProjectId.value,siteController.selectedsiteId.value);
    if (response != null) {
      if (response["success"] == true) {
        if (response["result"]!.isNotEmpty) {
          salesOrderNoList.value = response["result"];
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

  Future getSalesOrderNoDetList(salesId,BuildContext context) async {
    salesOrderNoDetList.value = [];
    var response = await CommonProvider.getSalesOrderNoDetList(salesId);
    if (response != null) {
      if (response.success == true) {
        if (response.result!.isNotEmpty) {
          salesOrderNoDetList.value = response.result!;

        } else {
          BaseUtitiles.showToast('No Data Found');
        }
      } else {
        BaseUtitiles.showToast(response.message ?? 'Something went wrong..');
      }
    } else {
      BaseUtitiles.showToast("Something went wrong..");
    }
  }

  Future getCheckApprovalLevel() async {
    checkApprovalLevelData.value = [];
    var response = await Mrn_Req_provider.getCheckApprovalLevel();
    if (response != null) {
      if (response["success"] == true) {
        if (response["result"]!.isNotEmpty) {
          checkApprovalLevelData.value = response["result"];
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


  Future<bool?> CheckmaterialBalQty() async {
    final value = await CommonProvider.checkMaterialBalqty();
    if (value != null) {
      if (value["success"] == true) {
        if (value["result"].isNotEmpty) {
          handleConfig(value["result"][0]);
        }
        else {
          BaseUtitiles.showToast('No Data Found');
        }
      }
      else {
        BaseUtitiles.showToast(value["message"] ?? 'Something went wrong..');
      }
    }
    else {
      BaseUtitiles.showToast("Something went wrong..");
    }
}

  Future<bool?> CheckBalQtyProAndSite() async {
    final value = await CommonProvider.checkBalQtyForProAndSite(projectController.selectedProjectId.value,siteController.selectedsiteId.value);
    if (value != null) {
      balQtyForProAndSite.value=value;
    }
    else {
      BaseUtitiles.showToast("Something went wrong..");
    }
  }

  void handleConfig(Map<String, dynamic> data) {
    if (data["projectWise"] == true) {
      activeType.value = true;
    }
    else if (data["siteIWise"] == true) {
      activeType.value = true;
    }
    else if (data["materialWise"] == true) {
      activeType.value = true;
    }
    else if (data["materialHeadWise"] == true) {
      activeType.value = true;
    }
    else {
      activeType.value = false;
    }
  }

  MaterialItemlistBal_clickEdit(int index) {
    double balQty = double.parse(
      Material_itemview_GetDbList.value[index].balqty.toString(),
    );

    double enteredQty =
    Addwork_qtyControllers[index].value.text.isEmpty
        ? 0
        : double.parse(
      Addwork_qtyControllers[index].value.text,
    );

    if (ReqType.value == "PO") {
      if ((!AppClient.isAnusamm || balQtyForProAndSite.value) &&
          enteredQty > balQty) {
        enteredQty = 0;
        Addwork_qtyControllers[index].text = "0.0";

        BaseUtitiles.showToast(
          "More than Bal Qty, Not Allowed",
        );
      } else {
        updateConsumTables();
      }
    } else {
      updateConsumTables();
    }
  }

  Future<void> getAppTypeList() async {
    appTypeList.clear();
    var response = await Mrn_Req_provider.getAppTypeListAPI();
    if (response != null) {
      if (response["success"] == true) {
        if (response["result"]!.isNotEmpty) {
          appTypeList.value.assignAll(response["result"]);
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

  setCheck(int id, bool value) {
    getmaterialvalue.forEach((element) {
      if (element.materialId == id) {
        element.isCheck = value;
      }
    });
  }

  serachsetCheck(int id, bool value) {
    list.forEach((element) {
      if (element.materialId == id) {
        element.isCheck = value;
      }
    });
  }

  Material_itemlist_textControllersInitiate() {
    Itemlist_qtyControllers.add(TextEditingController());
    Addwork_qtyControllers.add(TextEditingController());
    AddApprox_daysControllers.add(TextEditingController());
    Addwork_descControllers.add(TextEditingController());
    Addwork_remarksControllers.add(TextEditingController());
  }

  /// ----- Material add in db -----

  materiallist_Save_DB(BuildContext context) async {
    materialTableList.clear();
    int i = 0;
    int j = 0;
    int itemcount = 0;
    getmaterialvalue.forEach((element) {
      Material_itemlist_textControllersInitiate();
      if (element.isCheck == true) {
        if (Itemlist_qtyControllers[j].value.text == "0.0" ||
            Itemlist_qtyControllers[j].value.text == "0" ||
            Itemlist_qtyControllers[j].value.text == "") {}
        if (double.parse(Itemlist_qtyControllers[j].value.text) < 0) {}
        else if (ReqType.value == "PO" && !(AppClient.isAnusamm && !balQtyForProAndSite.value) &&
            activeType.value &&
            element.balqty <= 0.0) {
          itemcount++;
        } else {
          materialTableModel = Materiallist();
          materialTableModel.materialid = element.materialId!;
          materialTableModel.material = element.material!;
          materialTableModel.scale = element.scale!;
          materialTableModel.scaleId = element.scaleId;
          materialTableModel.stockqty = element.stockQty;
          materialTableModel.approxdays = 0;
          materialTableModel.qty = 0;
          materialTableModel.reqDetId = 0;
          materialTableModel.balqty = element.balqty;
          materialTableModel.remarks = "";
          materialTableModel.desc = "";

          Material_itemview_GetDbList.forEach((existingElement) {
            if (existingElement.materialid == materialTableModel.materialid) {
              i = 1;
              BaseUtitiles.showToast("Entries already exist");
            }
          });

          if (i == 0) {
            materialTableList.add(materialTableModel);
          } else {
            i = 0;
          }
        }
      }
      j++;
    });

    var savedatas =
        await materiallistService.Material_table_Save(materialTableList);
    if(itemcount>0){
      BaseUtitiles.showToast(itemcount.toString() + " Materials doesn't have a balqty");
    }
    return Navigator.pop(context, savedatas);
  }


  Future materiallist_SalesOrdSave_DB(BuildContext context) async {
    materialTableList.clear();

    int i = 0;

    salesOrderNoDetList.forEach((element) {
      Material_itemlist_textControllersInitiate();

      materialTableModel = Materiallist();

      materialTableModel.materialid = element.materialId!;
      materialTableModel.material = element.material!;
      materialTableModel.scale = element.scale ?? "";
      materialTableModel.scaleId = element.scaleId;
      materialTableModel.qty = element.qty;
      materialTableModel.reqDetId = 0;
      materialTableModel.remarks = "";
      materialTableModel.desc = "";

      i = 0;

      Material_itemview_GetDbList.forEach((existingElement) {
        if (existingElement.materialid == materialTableModel.materialid) {
          i = 1;
        }
      });

      if (i == 0) {
        materialTableList.add(materialTableModel);
      } else {
        BaseUtitiles.showToast("Entries already exist");
      }
    });

    var savedatas =
    await materiallistService.Material_table_Save(materialTableList);

    await getMaterialTablesDatas();

    return Navigator.pop(context, savedatas);
  }



  //Get Values
  Future getMaterialTablesDatas() async {
    Material_itemview_GetDbList.value = [];
    var Matlist = await materiallistService.MaterialItemlist_table_readAll();
    Matlist.forEach((user) {
      var materiallist = Materiallist();
      materiallist.materialid = user['materialid'];
      materiallist.material = user['material'];
      materiallist.scale = user['scale'];
      materiallist.stockqty = user['stockqty'];
      materiallist.qty = user['qty'];
      materiallist.reqQty = user["reqQty"];
      materiallist.approxdays = user["approxdays"];
      materiallist.balqty = user["balqty"];
      materiallist.scaleId = user['scaleId'];
      materiallist.reqDetId = user['reqDetId'];
      materiallist.remarks = user['remarks'];
      materiallist.desc = user['desc'];
      Material_itemview_GetDbList.add(materiallist);
    });
    setTextControllersValue();
  }

  //Set Value
  setTextControllersValue() async {
    for (var index = 0; index < Material_itemview_GetDbList.length; index++) {
      Material_itemlist_textControllersInitiate();
      Addwork_qtyControllers[index].text =
          Material_itemview_GetDbList.value[index].qty.toString();
      Addwork_remarksControllers[index].text =
          Material_itemview_GetDbList.value[index].remarks.toString();
      Addwork_descControllers[index].text =
          Material_itemview_GetDbList.value[index].desc.toString();
      AddApprox_daysControllers[index].text =
          Material_itemview_GetDbList.value[index].approxdays.toString();
    }
  }

  // qty edit
  MaterialItemlist_clickEdit() {
    for (var index = 0;
        index < Material_itemview_GetDbList.value.length;
        index++) {
      updateConsumTables();
    }
  }

  // qty Update to db
  updateConsumTables() async {
    int i = 0;
    updateListDatas.clear();
    Material_itemview_GetDbList.forEach((element) {
      if (Addwork_qtyControllers[i].value.text == "") {
        materialTableModel = Materiallist();
        materialTableModel.materialid = element.materialid!;
        materialTableModel.material = element.material!;
        materialTableModel.scale = element.scale!;
        materialTableModel.qty = double.parse("0");
        materialTableModel.approxdays = double.tryParse(AddApprox_daysControllers[i].value.text);
        materialTableModel.reqQty = element.reqQty;
        materialTableModel.stockqty = element.stockqty;
        materialTableModel.scaleId = element.scaleId;
        materialTableModel.reqDetId = element.reqDetId;
        materialTableModel.balqty = element.balqty;
        materialTableModel.desc = Addwork_descControllers[i].value.text;
        materialTableModel.remarks = Addwork_remarksControllers[i].value.text;
        updateListDatas.add(materialTableModel);
        i++;
      } else {
        materialTableModel = Materiallist();
        materialTableModel.materialid = element.materialid!;
        materialTableModel.material = element.material!;
        materialTableModel.scale = element.scale!;
        materialTableModel.scaleId = element.scaleId!;
        materialTableModel.reqDetId = element.reqDetId!;
        materialTableModel.qty = double.parse(Addwork_qtyControllers[i].value.text);
        materialTableModel.approxdays = double.tryParse(AddApprox_daysControllers[i].value.text);
        materialTableModel.reqQty = element.reqQty;
        materialTableModel.balqty = element.balqty;
        materialTableModel.stockqty = element.stockqty;
        materialTableModel.desc = Addwork_descControllers[i].value.text;
        materialTableModel.remarks = Addwork_remarksControllers[i].value.text;
        updateListDatas.add(materialTableModel);
        i++;
      }
    });
    await materiallistService.MaterialItemlist_table_Update(updateListDatas);
  }

  //Particular delete
  Future deleteParticularList(Materiallist data) async {
    deleteModelList.clear();
    materialTableModel = new Materiallist();
    materialTableModel.materialid = data.materialid;
    deleteModelList.add(materialTableModel);
    await materiallistService.materialdeleteById(deleteModelList);
  }

  delete_MaterialIntent_itemlist_Table() async {
    await materiallistService.MaterialItemlist_table_delete();
  }

  //----- POST and PUT JSON Values----
  Future SaveButton_MaterialIntentScreen(BuildContext context, int id) async {
    await Future.delayed(const Duration(seconds: 0));
    String body = materiasaveResponseToJson(MateriasaveResponse(
      //common
      id: id != 0 ? id : 0,
      reqOrdNo: autoYearWiseNoController.text.trim(),
      reqOrdDate: RequestDateController.text,
      reqdueDate: DuedateController.text,
      indentType: "POST",
      mrnType: int.tryParse(MrnType.value),
      projectId: projectController.selectedProjectId.value,
      siteId: siteController.selectedsiteId.value,
      reqRemarks: RemarksController.text,
      requestType: ReqType.value.toString(),
      isEdit: isResubmit ? true :  false,

      //save
      createdBy: isSubmit ? int.parse(loginController.EmpId()) : null,
      createdDt: isSubmit
          ? BaseUtitiles().convertToUtcIso(RequestDateController.text)
          : null,

      //update
      updatedBy: isResubmit ? int.parse(loginController.EmpId()) : null,
      updatedDate: isResubmit
          ? BaseUtitiles().convertToUtcIso(RequestDateController.text)
          : null,

      //verify
      verifyBy: isVerify ? int.parse(loginController.EmpId()) : null,
      verifyDate: isVerify
          ? BaseUtitiles().convertToUtcIso(RequestDateController.text)
          : null,
      verifyStatus: isResubmit ?Material_EditListApiValue[0].verifyStatus:isVerify ? "Y" : "N",
      preApproveStatus: isResubmit ?Material_EditListApiValue[0].preApproveStatus:"N",
      approveStatus: isResubmit ?Material_EditListApiValue[0].approveStatus:"N",
        salesOrdNo: selectedsalesOrdNoId.value,

      //det
      mMatReqMasLink:  getRequestDet(id)
    ));

    final list = await Mrn_Req_provider.SaveMaterialScreenEntryAPI(
        body, id, saveButton.value, context);

    if (list != null) {
      if (list["success"] == true) {
        if (saveButton.value == RequestConstant.VERIFY) {
          BaseUtitiles.showToast(list["message"]);
          await pendingListController.getPendingList();
          BaseUtitiles.popMultiple(context, count: 4);
        } else {
          BaseUtitiles.showToast(list["message"]);
          await getMrn_Req_EntryList();
          delete_MaterialIntent_itemlist_Table();
          Material_itemview_GetDbList.clear();
          BaseUtitiles.popMultiple(context, count: 3);
        }
      } else {
        BaseUtitiles.showToast(list?["message"] ?? "Something went wrong..");
        BaseUtitiles.popMultiple(context, count: 2);
      }
    } else {
      BaseUtitiles.showToast("Something went wrong..");
      BaseUtitiles.popMultiple(context, count: 2);
    }
  }

  List<MMatReqMasLink>? getRequestDet(materialReqOrdMasid) {
    getRequestDetList.value=[];
    Material_itemview_GetDbList.value.forEach((element) {
      if (element.qty > 0) {
        var list = MMatReqMasLink(
          id: element.reqDetId,
          materialReqOrdMasid: materialReqOrdMasid != 0 ? materialReqOrdMasid : 0,
          materialId: element.materialid,
          qty: element.qty,
          scaleId: element.scaleId,
          siteId: siteController.selectedsiteId.value,
          reqQty: isSubmit || isResubmit ? element.qty : isVerify ? element.reqQty : element.qty,
          remarks: element.remarks,
          level3Id: manPowerController.selectedIds.isEmpty?"0": manPowerController.selectedIds.join(','),
          reqDescription: element.desc,
          preApproveStatus: "N",
          approveStatus: "N",
          approxDays: ReqType.value=="CP"? element.approxdays:0
        );
        getRequestDetList.value.add(list);
      }
    });
    return getRequestDetList.value;
  }

  // ---------Edit Call API----------

  Future Material_Intentlist_editSaveDetTable({type,list}) async {
    materialTableList.clear();
    if(type=="Machinery"){
      list.forEach((element) {
        element.machineryReqOrdDetLink.forEach((val) {
          materialTableModel = Materiallist();
          materialTableModel.materialid = val.materialId!;
          materialTableModel.material = val.materialName!;
          materialTableModel.scale = val.scaleName!;
          materialTableModel.qty = val.qty;
          materialTableModel.reqQty = val.reqQty;
          materialTableModel.scaleId = val.scaleId;
          materialTableModel.reqDetId = val.id;
          materialTableModel.balqty = val.balQty;
          materialTableModel.remarks = val.remarks;
          materialTableModel.desc = val.reqDesc;
          materialTableModel.stockqty =
              double.tryParse(val.stockQty?.toString() ?? '0') ?? 0.0;
          materialTableList.add(materialTableModel);
        });
      });
    }
    else {
      Material_EditListApiValue.forEach((element) {
        element.requestDet.forEach((val) {
          materialTableModel = Materiallist();
          materialTableModel.materialid = val.matId!;
          materialTableModel.material = val.matName!;
          materialTableModel.scale = val.scale!;
          materialTableModel.qty = val.qty;
          materialTableModel.reqQty = val.reqQty;
          materialTableModel.scaleId = val.scaleId;
          materialTableModel.reqDetId = val.reqDetId;
          materialTableModel.balqty = val.balqty!;
          materialTableModel.stockqty = val.stockqty;
          materialTableModel.remarks = val.detRemarks!;
          materialTableModel.desc = val.detDescription;
          materialTableModel.approxdays = val.approxDays;
          materialTableList.add(materialTableModel);
        });
      });
    }
    var savedatas =
    await materiallistService.Material_table_Save(materialTableList);
    return savedatas;
  }

  Future MaterialIntentList_EditApi(int reqId, int pId, int sId, String MenuName, BuildContext context) async {
    await ClickUtils.run(() async {
      final value =
      await Mrn_Req_provider.Material_IntentList_editAPI(reqId);

      if (value != null) {
        if (value.success == true) {
          await delete_MaterialIntent_itemlist_Table();

          Material_EditListApiValue.value = [value.result];

          if (Material_EditListApiValue.isNotEmpty) {
            if (AppClient.isIosProjects){
              manPowerController.selectedIds.clear();
            for (var item in Material_EditListApiValue[0].requestDet) {
              final level3Ids = item.level3Id?.trim() ?? "";

              if (level3Ids.isNotEmpty && level3Ids != "0") {
                final ids = level3Ids
                    .split(',')
                    .map((e) => int.tryParse(e.trim()))
                    .whereType<int>()
                    .toList();

                manPowerController.selectedIds.addAll(ids);
              }
            }
            manPowerController.selectedIds.assignAll(
              manPowerController.selectedIds.toSet().toList(),
            );
          }
            Material_Intentlist_editSaveDetTable();

            getMaterialTablesDatas();

            saveButton.value = RequestConstant.RESUBMIT;

            await Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => MRNRequest_Indent_Entry(
                  heading: MenuName,
                ),
              ),
            );
          } else {
            BaseUtitiles.showToast("No Data Found");
          }
        } else {
          BaseUtitiles.showToast(
              value.message ?? 'Something went wrong..');
        }
      } else {
        BaseUtitiles.showToast('Something went wrong..');
      }
    });
  }
//--Entrylist Delete--

  Future<bool> Material_EntryList_DeleteApi(int reqId) async {
    return Mrn_Req_provider.Material_entryList_deleteAPI(reqId);
  }

  Future getPendingList_Alldatas(int reqId,String MenuName, context) async {
    pendingAllDatasList.value = [];
    final value =
         await Mrn_Req_provider.Material_IntentList_editAPI(reqId);
    if (value != null) {
      if (value.success == true) {
        pendingAllDatasList.value = [value.result];
        if (pendingAllDatasList.value.isNotEmpty) {
          if (AppClient.isIosProjects){
            manPowerController.selectedIds.clear();
            for (var item in pendingAllDatasList[0].requestDet) {
              final level3Ids = item.level3Id?.trim() ?? "";

              if (level3Ids.isNotEmpty && level3Ids != "0") {
                final ids = level3Ids
                    .split(',')
                    .map((e) => int.tryParse(e.trim()))
                    .whereType<int>()
                    .toList();

                manPowerController.selectedIds.addAll(ids);
              }
            }
            manPowerController.selectedIds.assignAll(
              manPowerController.selectedIds.toSet().toList(),
            );
          }
          pendingIntentAlldatas_SaveDetTable();
          getMaterialTablesDatas();
          saveButton.value = RequestConstant.VERIFY;
          FocusScope.of(context).unfocus();
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) =>  MRNRequest_Indent_Entry(heading: MenuName,)));
        } else {
          BaseUtitiles.showToast("No Data Found");
        }
      } else {
        BaseUtitiles.showToast(value.message ?? 'Something went wrong..');
      }
    } else {
      BaseUtitiles.showToast('Something went wrong..');
    }
  }

  Future pendingIntentAlldatas_SaveDetTable() async {
    materialTableList.clear();
    pendingAllDatasList.value.forEach((element) {
      element.requestDet.forEach((val) {
        materialTableModel = Materiallist();
        materialTableModel.materialid = val.matId!;
        materialTableModel.material = val.matName!;
        materialTableModel.scale = val.scale!;
        materialTableModel.qty = val.qty!;
        materialTableModel.reqQty = val.reqQty!;
        materialTableModel.scaleId = val.scaleId!;
        materialTableModel.reqDetId = val.reqDetId!;
        materialTableModel.balqty = val.balqty!;
        materialTableModel.remarks = val.detRemarks!;
        materialTableModel.stockqty = val.stockqty!;
        materialTableModel.desc = val.detDescription;
        materialTableModel.approxdays = val.approxDays;
        materialTableList.add(materialTableModel);
      });
    });
    var savedatas =
        await materiallistService.Material_table_Save(materialTableList);
    return savedatas;
  }

  Future DeleteAlert(BuildContext context, int index) async {
    return await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Alert!'),
        content: const Text('Do you want to Delete?'),
        actions: [
          Container(
            margin: const EdgeInsets.only(left: 20, right: 20),
            child: IntrinsicHeight(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text("Cancel",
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
                          bool result = await Material_EntryList_DeleteApi(MrnReqEtyList.value[index].reqMasId);
                          if (result) {
                            MrnReqEtyList.removeAt(index);
                            Navigator.of(context).pop();
                          }
                          else{
                            Navigator.of(context).pop();
                          }
                        },
                        child: const Text("Delete",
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
