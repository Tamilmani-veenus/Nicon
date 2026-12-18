// To parse this JSON data, do
//
//     final salesOrderNoDetlistModel = salesOrderNoDetlistModelFromJson(jsonString);

import 'dart:convert';

SalesOrderNoDetlistModel salesOrderNoDetlistModelFromJson(String str) => SalesOrderNoDetlistModel.fromJson(json.decode(str));

String salesOrderNoDetlistModelToJson(SalesOrderNoDetlistModel data) => json.encode(data.toJson());

class SalesOrderNoDetlistModel {
  bool? success;
  List<Result>? result;
  String? message;

  SalesOrderNoDetlistModel({
    this.success,
    this.result,
    this.message
  });

  factory SalesOrderNoDetlistModel.fromJson(Map<String, dynamic> json) => SalesOrderNoDetlistModel(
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
  int? salesOrderMasId;
  int? materialId;
  String? material;
  String? partno;
  String? sno;
  int? scaleId;
  String? scale;
  String? hsnCode;
  String? dueOn;
  double? qty;
  double? amount;
  double? rate;

  Result({
    this.id,
    this.salesOrderMasId,
    this.materialId,
    this.material,
    this.partno,
    this.sno,
    this.scaleId,
    this.scale,
    this.hsnCode,
    this.dueOn,
    this.qty,
    this.amount,
    this.rate,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    id: json["id"],
    salesOrderMasId: json["salesOrderMasId"],
    materialId: json["materialId"],
    material: json["itemName"],
    partno: json["partno"],
    sno: json["sno"],
    scaleId: json["scaleId"],
    scale: json["scaleName"],
    hsnCode: json["hsnCode"],
    dueOn: json["dueOn"],
    qty: json["qty"],
    amount: json["amount"],
    rate: json["rate"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "salesOrderMasId": salesOrderMasId,
    "materialId": materialId,
    "itemName": material,
    "partno": partno,
    "sno": sno,
    "scaleId": scaleId,
    "scaleName": scale,
    "hsnCode": hsnCode,
    "dueOn": dueOn,
    "qty": qty,
    "amount": amount,
    "rate": rate,
  };
}
