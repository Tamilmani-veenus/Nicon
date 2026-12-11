// To parse this JSON data, do
//
//     final poRateAmdDetRes = poRateAmdDetResFromJson(jsonString);

import 'dart:convert';

PoRateAmdDetRes poRateAmdDetResFromJson(String str) => PoRateAmdDetRes.fromJson(json.decode(str));

String poRateAmdDetResToJson(PoRateAmdDetRes data) => json.encode(data.toJson());

class PoRateAmdDetRes {
  bool? success;
  List<Result>? result;
  String? message;

  PoRateAmdDetRes({
    this.success,
    this.result,
    this.message
  });

  factory PoRateAmdDetRes.fromJson(Map<String, dynamic> json) => PoRateAmdDetRes(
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
  int? id;
  int? amdDetId;
  int? itemid;
  String? itemname;
  int? unit;
  String? scaleName;
  dynamic poRate;
  double? sgstPer;
  double? cgstPer;
  double? igstPer;
  double? amdRate;
  double? sgstPercentage;
  double? cgstPercentage;
  double? igstPercentage;
  bool? gstChk;

  Result({
    this.id,
    this.amdDetId,
    this.itemid,
    this.itemname,
    this.unit,
    this.scaleName,
    this.poRate,
    this.sgstPer,
    this.cgstPer,
    this.igstPer,
    this.amdRate,
    this.sgstPercentage,
    this.cgstPercentage,
    this.igstPercentage,
    this.gstChk,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    id: json["id"],
    amdDetId: json["AmdDetId"],
    itemid: json["itemid"],
    itemname: json["itemname"],
    unit: json["Unit"],
    scaleName: json["ScaleName"],
    poRate: json["PoRate"],
    sgstPer: json["SGSTPer"],
    cgstPer: json["CGSTPer"],
    igstPer: json["IGSTPer"],
    amdRate: json["AMDRate"],
    sgstPercentage: json["SGSTPercentage"],
    cgstPercentage: json["CGSTPercentage"],
    igstPercentage: json["IGSTPercentage"],
    gstChk: json["SitChk"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "AmdDetId": amdDetId,
    "itemid": itemid,
    "itemname": itemname,
    "Unit": unit,
    "ScaleName": scaleName,
    "PoRate": poRate,
    "SGSTPer": sgstPer,
    "CGSTPer": cgstPer,
    "IGSTPer": igstPer,
    "AMDRate": amdRate,
    "SGSTPercentage": sgstPercentage,
    "CGSTPercentage": cgstPercentage,
    "IGSTPercentage": igstPercentage,
    "SitChk": gstChk,
  };
}
