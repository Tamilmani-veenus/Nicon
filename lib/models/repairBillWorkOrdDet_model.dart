// To read and write JSON:
//
//   final repairBillWorkOrderDetRes = repairBillWorkOrderDetResFromJson(json);
//   final json = repairBillWorkOrderDetResToJson(repairBillWorkOrderDetRes);

import 'dart:convert';

RepairBillWorkOrderDetRes repairBillWorkOrderDetResFromJson(String str) => RepairBillWorkOrderDetRes.fromJson(json.decode(str));

String repairBillWorkOrderDetResToJson(RepairBillWorkOrderDetRes data) => json.encode(data.toJson());

class RepairBillWorkOrderDetRes {
  bool? success;
  Result? result;
  String? message;

  RepairBillWorkOrderDetRes({
    this.success,
    this.result,
    this.message
  });

  factory RepairBillWorkOrderDetRes.fromJson(Map<String, dynamic> json) => RepairBillWorkOrderDetRes(
    success: json["success"],
    result: json["result"] == null ? null : Result.fromJson(json["result"]),
    message: json["message"]
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "result": result?.toJson(),
    "message": message
  };
}

class Result {
  int? id;
  String? workOrderNo;
  DateTime? entryDate;
  String? entryType;
  int? projectId;
  int? siteId;
  int? supplierId;
  int? repairConsumptionId;
  double? roundOff;
  double? workOrderAmount;
  double? netAmount;
  String? remarks;
  String? termsCondition;
  String? workStatus;
  String? mailStatus;
  String? downloadStatus;
  String? active;
  int? createdBy;
  String? createdDt;
  int? verifyBy;
  String? verifyStatus;
  dynamic verifyDt;
  int? approvedBy;
  String? approveStatus;
  dynamic approveDt;
  dynamic mailDate;
  String? projectName;
  String? siteName;
  dynamic subContractorName;
  String? supplierName;
  String? createdName;
  dynamic verifyName;
  dynamic approveName;
  String? repairConsumptionNo;
  List<RepairWorkOrderDetlink>? repairWorkOrderDetlink;
  List<dynamic>? repairWorkOrderAddLessSetuplink;

  Result({
    this.id,
    this.workOrderNo,
    this.entryDate,
    this.entryType,
    this.projectId,
    this.siteId,
    this.supplierId,
    this.repairConsumptionId,
    this.roundOff,
    this.workOrderAmount,
    this.netAmount,
    this.remarks,
    this.termsCondition,
    this.workStatus,
    this.mailStatus,
    this.downloadStatus,
    this.active,
    this.createdBy,
    this.createdDt,
    this.verifyBy,
    this.verifyStatus,
    this.verifyDt,
    this.approvedBy,
    this.approveStatus,
    this.approveDt,
    this.mailDate,
    this.projectName,
    this.siteName,
    this.subContractorName,
    this.supplierName,
    this.createdName,
    this.verifyName,
    this.approveName,
    this.repairConsumptionNo,
    this.repairWorkOrderDetlink,
    this.repairWorkOrderAddLessSetuplink,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    id: json["id"],
    workOrderNo: json["workOrderNo"],
    entryDate: json["entryDate"] == null ? null : DateTime.parse(json["entryDate"]),
    entryType: json["entryType"],
    projectId: json["projectId"],
    siteId: json["siteId"],
    supplierId: json["supplierId"],
    repairConsumptionId: json["repairConsumptionId"],
    roundOff: json["roundOff"],
    workOrderAmount: json["workOrderAmount"],
    netAmount: json["netAmount"],
    remarks: json["remarks"],
    termsCondition: json["termsCondition"],
    workStatus: json["workStatus"],
    mailStatus: json["mailStatus"],
    downloadStatus: json["downloadStatus"],
    active: json["active"],
    createdBy: json["createdBy"],
    createdDt: json["createdDt"],
    verifyBy: json["verifyBy"],
    verifyStatus: json["verifyStatus"],
    verifyDt: json["verifyDt"],
    approvedBy: json["approvedBy"],
    approveStatus: json["approveStatus"],
    approveDt: json["approveDt"],
    mailDate: json["mailDate"],
    projectName: json["projectName"],
    siteName: json["siteName"],
    subContractorName: json["subContractorName"],
    supplierName: json["supplierName"],
    createdName: json["createdName"],
    verifyName: json["verifyName"],
    approveName: json["approveName"],
    repairConsumptionNo: json["repairConsumptionNo"],
    repairWorkOrderDetlink: json["repairWorkOrderDetlink"] == null ? null : List<RepairWorkOrderDetlink>.from(json["repairWorkOrderDetlink"]!.map((x) => RepairWorkOrderDetlink.fromJson(x))),
    repairWorkOrderAddLessSetuplink: json["repairWorkOrderAddLessSetuplink"] == null ? null : List<dynamic>.from(json["repairWorkOrderAddLessSetuplink"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "workOrderNo": workOrderNo,
    "entryDate": entryDate == null ? null : "${entryDate!.year.toString().padLeft(4, '0')}-${entryDate!.month.toString().padLeft(2, '0')}-${entryDate!.day.toString().padLeft(2, '0')}",
    "entryType": entryType,
    "projectId": projectId,
    "siteId": siteId,
    "supplierId": supplierId,
    "repairConsumptionId": repairConsumptionId,
    "roundOff": roundOff,
    "workOrderAmount": workOrderAmount,
    "netAmount": netAmount,
    "remarks": remarks,
    "termsCondition": termsCondition,
    "workStatus": workStatus,
    "mailStatus": mailStatus,
    "downloadStatus": downloadStatus,
    "active": active,
    "createdBy": createdBy,
    "createdDt": createdDt,
    "verifyBy": verifyBy,
    "verifyStatus": verifyStatus,
    "verifyDt": verifyDt,
    "approvedBy": approvedBy,
    "approveStatus": approveStatus,
    "approveDt": approveDt,
    "mailDate": mailDate,
    "projectName": projectName,
    "siteName": siteName,
    "subContractorName": subContractorName,
    "supplierName": supplierName,
    "createdName": createdName,
    "verifyName": verifyName,
    "approveName": approveName,
    "repairConsumptionNo": repairConsumptionNo,
    "repairWorkOrderDetlink": repairWorkOrderDetlink == null ? null : List<dynamic>.from(repairWorkOrderDetlink!.map((x) => x.toJson())),
    "repairWorkOrderAddLessSetuplink": repairWorkOrderAddLessSetuplink == null ? null : List<dynamic>.from(repairWorkOrderAddLessSetuplink!.map((x) => x)),
  };
}

class RepairWorkOrderDetlink {
  int? id;
  int? workOrderDetId;
  String? itemDesc;
  double? qty;
  int? unit;
  String? scaleName;
  double? rate;
  double? amount;
  String? workRemarks;

  RepairWorkOrderDetlink({
    this.id,
    this.workOrderDetId,
    this.itemDesc,
    this.qty,
    this.unit,
    this.scaleName,
    this.rate,
    this.amount,
    this.workRemarks,
  });

  factory RepairWorkOrderDetlink.fromJson(Map<String, dynamic> json) => RepairWorkOrderDetlink(
    id: json["id"],
    workOrderDetId: json["repairWorkOrderMasId"],
    itemDesc: json["itemDescription"],
    qty: json["qty"],
    unit: json["unit"],
    scaleName: json["scaleName"],
    rate: json["rate"],
    amount: json["amount"],
    workRemarks: json["workRemarks"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "repairWorkOrderMasId": workOrderDetId,
    "itemDescription": itemDesc,
    "qty": qty,
    "unit": unit,
    "scaleName": scaleName,
    "rate": rate,
    "amount": amount,
    "workRemarks": workRemarks,
  };
}

