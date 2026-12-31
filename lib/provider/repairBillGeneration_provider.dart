import 'dart:convert';

import '../apimanager/apimanager.dart';
import '../models/repairBillEditRes_model.dart';
import '../models/repairBillWorkOrdDet_model.dart';
import '../models/repairBill_Listmodel.dart';
import '../utilities/apiconstant.dart';
import '../utilities/baseutitiles.dart';
import '../utilities/requestconstant.dart';

class RepairBillGenerationProvider {

  static Future<RepairBillGenListModel?> getRepairBillEntry_List(String frdate, String todate) async {
    try{
      final value = await ApiManager.getAPICall(ApiConstant.GET_REPAIRBILL_ENTRY_LIST + "?fromDate=$frdate&toDate=$todate");
      print("AdvEntryList:" + value);
      return repairBillGenListModelFromJson(value);
    }
    catch(e,t){
      print("ERROR.....$e");
      print("ERRORR..>${t}");
      return null;
    }
  }

  static Future<dynamic> getRepairBillWorkOrdNo(int pId,int sId, int supId) async {
    try {
      final value = await ApiManager.getAPICall("${ApiConstant.GET_REPAIRBILL_WORKORDNO}?projectId=$pId&siteId=$sId&supplierId=$supId");
      print('API Response: ${value}');
      return jsonDecode(value);

    } catch (error) {
      print("Error == $error");
      return null;
    }
  }

  static Future<RepairBillWorkOrderDetRes?> getWorkOrderList(int workOrderNo) async {
    try{
      final value = await ApiManager.getAPICall(
          "${ApiConstant.GET_REPAIRBILL_WORKORDERDET_LIST}?id=$workOrderNo&isEdit=true"
      );
      print("AdvEntryList:" + value);
      return repairBillWorkOrderDetResFromJson(value);
    }
    catch(e,s){
      print("ERROR.....$e");
      print("ERROR...${s}");
      return null;
    }
  }

  static SaveSubContScreenEntryAPI(String body, int id, context) async {
    try {
      var response;

      if (id != 0) {
        response = await ApiManager.putUpdateAPIButton("${ApiConstant.PUT_REPAIRBILL_UPDATE_API}?id=$id", body);
      } else {
        response = await ApiManager.postAPICall(ApiConstant.REPAIRBILL_SAVE_API, body);
      }
      print("rrrrrr..${jsonDecode(response)}");
      return jsonDecode(response);

    }  catch (error) {
      print("Error == $error");
      return null;
    }
  }

  static Future<RepairBillEditRes?> repairBill_entryList_editAPI(int workId,checksts) async {
    try{
      final value = await ApiManager.getAPICall("${ApiConstant.EDIT_REPAIRBILL_API}?id=$workId&isEdit=$checksts");
      print("AdvEntryList:" + value);
      return repairBillEditResFromJson(value);
    }
    catch(e,F){
      print("ERROR.....$e");
      print("ERROR.....$F");
      return null;
    }
  }

  static Future<bool> entryList_deleteAPI(int WorkId,status) async {
    try {
      final response = await ApiManager.deleteAPICall(
          "${ApiConstant.DELETE_REPAIRBILL_API}?id=$WorkId&isList=$status");

      final Map<String, dynamic> decoded = jsonDecode(response);


      bool isSuccess = decoded["success"] == true;

      final message = decoded["message"] ??
          (isSuccess
              ? "Deleted successfully"
              : "Something went wrong");

      BaseUtitiles.showToast(message);

      return isSuccess;
    } catch (error) {
      print("Delete API Error: $error");
      BaseUtitiles.showToast(RequestConstant.SOMETHINGWENT_WRONG);
      return false;
    }
  }
}