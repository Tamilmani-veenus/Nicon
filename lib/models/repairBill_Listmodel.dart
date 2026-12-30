// To read and write JSON:
//
//   final repairBillGenListModel = repairBillGenListModelFromJson(json);
//   final json = repairBillGenListModelToJson(repairBillGenListModel);

import 'dart:convert';

RepairBillGenListModel repairBillGenListModelFromJson(String str) => RepairBillGenListModel.fromJson(json.decode(str));

String repairBillGenListModelToJson(RepairBillGenListModel data) => json.encode(data.toJson());

class RepairBillGenListModel {
  bool? success;
  List<Result>? result;
  String? message;

  RepairBillGenListModel({
    this.success,
    this.result,
    this.message
  });

  factory RepairBillGenListModel.fromJson(Map<String, dynamic> json) => RepairBillGenListModel(
    success: json["success"],
    result: json["result"] == null ? null : List<Result>.from(json["result"]!.map((x) => Result.fromJson(x))),
    message: json["message"]
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "result": result == null ? null : List<dynamic>.from(result!.map((x) => x.toJson())),
    "message": message
  };
}

class Result {
  int? id;
  String? workNo;
  String? entryType;
  String? workDate;
  int? projectId;
  int? siteId;
  int? supplierId;
  int? workOrderId;
  int? netBillAmount;
  int? finalBillAmount;
  double? netPayAmount;
  int? roundOff;
  int? billAmount;
  int? creditAmount;
  dynamic creditRemarks;
  int? debitAmount;
  dynamic debitRemarks;
  String? paymentDate;
  dynamic remarks;
  int? createdBy;
  String? createdDt;
  int? verifyBy;
  String? verifyStatus;
  dynamic verifyDt;
  int? approvedBy;
  String? approveStatus;
  dynamic approveDt;
  String? createdByName;
  dynamic verifyByName;
  dynamic approveByName;
  String? projectName;
  String? siteName;
  String? supplierName;
  String? status;
  dynamic repairWorkQtydetLink;
  dynamic repairBillAddLessSetupLink;

  Result({
    this.id,
    this.workNo,
    this.entryType,
    this.workDate,
    this.projectId,
    this.siteId,
    this.supplierId,
    this.workOrderId,
    this.netBillAmount,
    this.finalBillAmount,
    this.netPayAmount,
    this.roundOff,
    this.billAmount,
    this.creditAmount,
    this.creditRemarks,
    this.debitAmount,
    this.debitRemarks,
    this.paymentDate,
    this.remarks,
    this.createdBy,
    this.createdDt,
    this.verifyBy,
    this.verifyStatus,
    this.verifyDt,
    this.approvedBy,
    this.approveStatus,
    this.approveDt,
    this.createdByName,
    this.verifyByName,
    this.approveByName,
    this.projectName,
    this.siteName,
    this.supplierName,
    this.status,
    this.repairWorkQtydetLink,
    this.repairBillAddLessSetupLink,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    id: json["id"],
    workNo: json["workNo"],
    entryType: json["entryType"],
    workDate: json["workDate"],
    projectId: json["projectId"],
    siteId: json["siteId"],
    supplierId: json["supplierId"],
    workOrderId: json["workOrderId"],
    netBillAmount: json["netBillAmount"],
    finalBillAmount: json["finalBillAmount"],
    netPayAmount: json["netPayAmount"],
    roundOff: json["roundOff"],
    billAmount: json["billAmount"],
    creditAmount: json["creditAmount"],
    creditRemarks: json["creditRemarks"],
    debitAmount: json["debitAmount"],
    debitRemarks: json["debitRemarks"],
    paymentDate: json["paymentDate"],
    remarks: json["remarks"],
    createdBy: json["createdBy"],
    createdDt: json["createdDt"],
    verifyBy: json["verifyBy"],
    verifyStatus: json["verifyStatus"],
    verifyDt: json["verifyDt"],
    approvedBy: json["approvedBy"],
    approveStatus: json["approveStatus"],
    approveDt: json["approveDt"],
    createdByName: json["createdByName"],
    verifyByName: json["verifyByName"],
    approveByName: json["approveByName"],
    projectName: json["projectName"],
    siteName: json["siteName"],
    supplierName: json["supplierName"],
    status: json["status"],
    repairWorkQtydetLink: json["repairWorkQtydetLink"],
    repairBillAddLessSetupLink: json["repairBillAddLessSetupLink"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "workNo": workNo,
    "entryType": entryType,
    "workDate": workDate,
    "projectId": projectId,
    "siteId": siteId,
    "supplierId": supplierId,
    "workOrderId": workOrderId,
    "netBillAmount": netBillAmount,
    "finalBillAmount": finalBillAmount,
    "netPayAmount": netPayAmount,
    "roundOff": roundOff,
    "billAmount": billAmount,
    "creditAmount": creditAmount,
    "creditRemarks": creditRemarks,
    "debitAmount": debitAmount,
    "debitRemarks": debitRemarks,
    "paymentDate": paymentDate,
    "remarks": remarks,
    "createdBy": createdBy,
    "createdDt": createdDt,
    "verifyBy": verifyBy,
    "verifyStatus": verifyStatus,
    "verifyDt": verifyDt,
    "approvedBy": approvedBy,
    "approveStatus": approveStatus,
    "approveDt": approveDt,
    "createdByName": createdByName,
    "verifyByName": verifyByName,
    "approveByName": approveByName,
    "projectName": projectName,
    "siteName": siteName,
    "supplierName": supplierName,
    "status": status,
    "repairWorkQtydetLink": repairWorkQtydetLink,
    "repairBillAddLessSetupLink": repairBillAddLessSetupLink,
  };
}

