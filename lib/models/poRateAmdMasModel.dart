// To parse this JSON data, do
//
//     final poRateAmdMasRes = poRateAmdMasResFromJson(jsonString);

import 'dart:convert';

PoRateAmdMasRes poRateAmdMasResFromJson(String str) => PoRateAmdMasRes.fromJson(json.decode(str));

String poRateAmdMasResToJson(PoRateAmdMasRes data) => json.encode(data.toJson());

class PoRateAmdMasRes {
  bool? success;
  List<Result>? result;
  String? message;

  PoRateAmdMasRes({
    this.success,
    this.result,
    this.message
  });

  factory PoRateAmdMasRes.fromJson(Map<String, dynamic> json) => PoRateAmdMasRes(
    success: json["success"],
    result: json["result"] == null ? [] : List<Result>.from(json["result"]!.map((x) => Result.fromJson(x))),
    message: json["message"]
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "result": result == null ? [] : List<dynamic>.from(result!.map((x) => x.toJson())),
    "message": message
  };
}

class Result {
  String? purOrdNo;
  int? purOrdmasId;
  String? purOrdDate;
  int? createdBy;
  String? purAmdno;
  String? puramddate;
  int? projectid;
  String? projectName;
  String? siteName;
  int? siteid;
  int? supplierid;
  String? supplierName;
  String? remarks;
  String? preparedbyname;
  String? approvedbyname;
  int? approveBy;
  String? amdDate;

  Result({
    this.purOrdNo,
    this.purOrdmasId,
    this.purOrdDate,
    this.createdBy,
    this.purAmdno,
    this.puramddate,
    this.projectid,
    this.projectName,
    this.siteName,
    this.siteid,
    this.supplierid,
    this.supplierName,
    this.remarks,
    this.preparedbyname,
    this.approvedbyname,
    this.approveBy,
    this.amdDate,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    purOrdNo: json["Pur_ord_No"],
    purOrdmasId: json["PurOrdmasId"],
    purOrdDate: json["Pur_ord_date"],
    createdBy: json["CreatedBy"],
    purAmdno: json["PurAmdno"],
    puramddate: json["puramddate"],
    projectid: json["Projectid"],
    projectName: json["ProjectName"],
    siteName: json["SiteName"],
    siteid: json["Siteid"],
    supplierid: json["Supplierid"],
    supplierName: json["SupplierName"],
    remarks: json["Remarks"],
    preparedbyname: json["Preparedbyname"],
    approvedbyname: json["Approvedbyname"],
    approveBy: json["ApproveBy"],
    amdDate: json["AmdDate"],
  );

  Map<String, dynamic> toJson() => {
    "Pur_ord_No": purOrdNo,
    "PurOrdmasId": purOrdmasId,
    "Pur_ord_date": purOrdDate,
    "CreatedBy": createdBy,
    "PurAmdno": purAmdno,
    "puramddate": puramddate,
    "Projectid": projectid,
    "ProjectName": projectName,
    "SiteName": siteName,
    "Siteid": siteid,
    "Supplierid": supplierid,
    "SupplierName": supplierName,
    "Remarks": remarks,
    "Preparedbyname": preparedbyname,
    "Approvedbyname": approvedbyname,
    "ApproveBy": approveBy,
    "AmdDate": amdDate,
  };
}
