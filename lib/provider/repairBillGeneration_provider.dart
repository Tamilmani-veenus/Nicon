import 'dart:convert';

import '../apimanager/apimanager.dart';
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