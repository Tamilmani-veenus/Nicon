import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:http_parser/http_parser.dart';
import 'package:http/http.dart' as http;
import '../apimanager/apimanager.dart';
import '../db_model/cmpnmr_savereq_model.dart';
import '../models/cmpnmr_edit_resmodel.dart';
import '../models/companynmrentrylist_model.dart';
import '../models/companynmrlist_resmodel.dart';
import '../models/nmrwklybill_deduction_save_model.dart';
import '../utilities/apiconstant.dart';
import '../utilities/baseutitiles.dart';
import '../utilities/requestconstant.dart';

class CompanyNmrAttendance_Provider {

  static Future<CompanyNmrEntryListmodel?> Company_NmrEntryListAPI(String frdate, String todate) async {
    try {
      var value = await ApiManager.getAPICall("${ApiConstant.GET_COMPANY_NMRENTRYLISTAPI}?FromDate=$frdate&ToDate=$todate");
      return companyNmrEntryListmodelFromJson(value);
    } catch (error) {
      print(error);
      return null;

    }
  }

  static Future getLabourStatusListAPI() async {
    try {
      var value = await ApiManager.getAPICall(ApiConstant.GET_LABOUR_STATUS_LISTAPI);
      return jsonDecode(value);
    } catch (error) {
      print(error);
      return null;
    }
  }

  static Future<bool> entryList_deleteAPI(int reqId) async {
    try {
      final response = await ApiManager.deleteAPICall(
          "${ApiConstant.DELETE_COMPANYNMRLIST_API}?id=$reqId");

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

  static Future<CmpNmrEditResModel?> Company_NmrList_EditAPI(attenId,status) async {
    try {
      var value = await ApiManager.getAPICall("${ApiConstant.GET_COMPANY_NMRLISTEDIT_API}?LabrAttdId=$attenId&CheckEdit=$status");
      return cmpNmrEditResModelFromJson(value);
    } catch (error) {
      print(error);
      return null;

    }
  }

  static Future<CompanyNmrAddListResModel?> getLabourListAPI(SubcontId) async {
    try {
      var value = await ApiManager.getAPICall("${ApiConstant.GET_COMPANY_NMRALLLISTAPI}?subcontractorId=$SubcontId");
      return companyNmrAddListResModelFromJson(value);
    } catch (error) {
      print(error);
      return null;

    }
  }

  // -----------Save API------------

  static SaveEntryScreenAPI(String body, int reqId, context) async {

    try {
      var response;
       response = await ApiManager.postAPICall(ApiConstant.COMPANY_NMR_SAVE_API, body);
      return jsonDecode(response);

    }  catch (error) {
      print("Error == $error");
      return null;
    }
  }

  static Future<dynamic> SaveEntryScreenAPIWithImages(CmpNmrSaveReqModel data, imagesPath) async {
    try {
      final url =  ApiConstant.COMPANY_NMR_SAVE_API;
      print("eeeee....${url}");

      final request = http.MultipartRequest(
        'POST',
        Uri.parse(url),
      );

      request.headers.addAll(RequestConstant.postHeaders());

      final bodyData = data.toJson();
      bodyData.remove('NMRLbrattendDetLink');

      bodyData.forEach((key, value) {
        if (value != null) {
          request.fields[key] = value.toString();
        }
      });

      if (data.nmrLbrattendDetLink != null && data.nmrLbrattendDetLink!.isNotEmpty) {
        for (int i = 0; i < data.nmrLbrattendDetLink!.length; i++) {
          final det = data.nmrLbrattendDetLink![i];

          request.fields['NMRLbrattendDetLink[$i].id'] = (det.id ?? 0).toString();
          request.fields['NMRLbrattendDetLink[$i].nmrLabourAttendanceMasId'] = (det.nmrLabourAttendanceMasId ?? 0).toString();
          request.fields['NMRLbrattendDetLink[$i].nmrLabourInfoId'] = (det.nmrLabourInfoId ?? 0).toString();
          request.fields['NMRLbrattendDetLink[$i].siteId'] = (det.siteId ?? 0).toString();
          request.fields['NMRLbrattendDetLink[$i].status'] = (det.status ?? 0).toString();
          request.fields['NMRLbrattendDetLink[$i].wages'] = (det.wages ?? 0).toString();
          request.fields['NMRLbrattendDetLink[$i].otHrs'] = (det.otHrs ?? 0).toString();
          request.fields['NMRLbrattendDetLink[$i].advance'] = (det.advance ?? 0).toString();
          request.fields['NMRLbrattendDetLink[$i].remarks'] = (det.remarks ?? 0).toString();
          request.fields['NMRLbrattendDetLink[$i].busFare'] = (det.busFare ?? 0).toString();
          request.fields['NMRLbrattendDetLink[$i].shift'] = (det.shift ?? 0).toString();
          request.fields['NMRLbrattendDetLink[$i].otAmount'] = (det.otAmount ?? 0).toString();
          request.fields['NMRLbrattendDetLink[$i].morotHrs'] = (det.morotHrs ?? 0).toString();
          request.fields['NMRLbrattendDetLink[$i].morotAmt'] = (det.morotAmt ?? 0).toString();
          request.fields['NMRLbrattendDetLink[$i].eveotHrs'] = (det.eveotHrs ?? 0).toString();
          request.fields['NMRLbrattendDetLink[$i].eveotAmt'] = (det.eveotAmt ?? 0).toString();
          request.fields['NMRLbrattendDetLink[$i].nmrLabourCategoryId'] = (det.nmrLabourCategoryId ?? 0).toString();
        }
      }
      if (imagesPath.isNotEmpty) {
        for (File file in imagesPath) {
          request.files.add(
            await http.MultipartFile.fromPath(
              'AttendImage',
              file.path,
              contentType: MediaType('image', 'jpeg'),
            ),
          );
        }
      }

      if (kDebugMode) {
        print("Fields: ${request.fields}");
        print("Files: ${request.files.map((f) => f.filename).toList()}");
      }

      final response = await request.send();
      final responseBody = await response.stream.bytesToString();
      print("XXXXXXXXXXXXzzzzzzzzzzz...${response}");
      print("XXXXXXXXXXXX...${responseBody}");
      return jsonDecode(responseBody);

    } catch (error) {
      print("Error == $error");
      return null;
    }
  }

}