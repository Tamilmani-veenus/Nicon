// To parse this JSON data, do
//
//     final nmrItemlist = nmrItemlistFromJson(jsonString);

import 'dart:convert';

NmrItemlist nmrItemlistFromJson(String str) => NmrItemlist.fromJson(json.decode(str));

String nmrItemlistToJson(NmrItemlist data) => json.encode(data.toJson());

class NmrItemlist {
  bool? success;
  String? message;
  List<Result>? result;

  NmrItemlist({
    this.success,
    this.message,
    this.result,
  });

  factory NmrItemlist.fromJson(Map<String, dynamic> json) => NmrItemlist(
    success: json["success"],
    message: json["message"],
    result: json["result"]==null?[]:List<Result>.from(json["result"].map((x) => Result.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "result": result==null?[]:List<dynamic>.from(result!.map((x) => x.toJson())),
  };
}

class Result {
  String? projectName;
  int? projectId;
  String? siteName;
  int? siteId;
  int? categoryId;
  String? categoryName;
  double? nmrAmount;
  dynamic totalNos;
  double? rate;
  double? totalOtAmount;
  double? netAmt;

  Result({
    this.projectName,
    this.projectId,
    this.siteName,
    this.siteId,
    this.categoryId,
    this.categoryName,
    this.nmrAmount,
    this.totalNos,
    this.rate,
    this.totalOtAmount,
    this.netAmt,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    projectName: json["ProjectName"] ?? json["projectName"],
    projectId: json["ProjectId"] ?? json["projectid"],
    siteName: json["SiteName"] ?? json["siteName"],
    siteId: json["SiteId"] ?? json["siteid"],
    categoryId: json["CategoryId"],
    categoryName: json["CategoryName"] ?? json["categoryName"],
    nmrAmount: json["NMRAMT"] ?? json["NMRAmount"],
    totalNos: json["totnos"] ?? json["totalNos"],
    rate: json["Rate"],
    totalOtAmount: json["total_otamt"] ?? json['totalOTAmount'],
    netAmt: json["NetAmt"] ?? json["NetAmount"],
  );

  Map<String, dynamic> toJson() => {
    "ProjectName": projectName,
    "ProjectId": projectId,
    "SiteName": siteName,
    "SiteId": siteId,
    "CategoryId": categoryId,
    "CategoryName": categoryName,
    "NMRAMT": nmrAmount,
    "totnos": totalNos,
    "Rate": rate,
    "total_otamt": totalOtAmount,
    "NetAmt": netAmt,
  };
}
