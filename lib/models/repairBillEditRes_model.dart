// To read and write JSON:
//
//   final repairBillEditRes = repairBillEditResFromJson(json);
//   final json = repairBillEditResToJson(repairBillEditRes);

import 'dart:convert';

RepairBillEditRes repairBillEditResFromJson(String str) => RepairBillEditRes.fromJson(json.decode(str));

String repairBillEditResToJson(RepairBillEditRes data) => json.encode(data.toJson());

class RepairBillEditRes {
  bool? success;
  Result? result;
  String? message;

  RepairBillEditRes({
    this.success,
    this.result,
    this.message
  });

  factory RepairBillEditRes.fromJson(Map<String, dynamic> json) => RepairBillEditRes(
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
  String? workNo;
  String? entryType;
  String? workDate;
  int? projectId;
  int? siteId;
  int? supplierId;
  int? workOrderId;
  double? netBillAmount;
  double? finalBillAmount;
  double? netPayAmount;
  double? roundOff;
  double? billAmount;
  double? creditAmount;
  String? creditRemarks;
  double? debitAmount;
  String? debitRemarks;
  String? paymentDate;
  String? remarks;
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
  dynamic status;
  String? workOrderNo;
  List<RepairWorkQtydetLink>? repairWorkQtydetLink;
  List<RepairBillAddLessSetupLink>? repairBillAddLessSetupLink;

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
    this.workOrderNo,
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
      workOrderNo: json["workOrderNo"],
    repairWorkQtydetLink: json["repairWorkQtydetLink"] == null ? null : List<RepairWorkQtydetLink>.from(json["repairWorkQtydetLink"]!.map((x) => RepairWorkQtydetLink.fromJson(x))),
    repairBillAddLessSetupLink: json["repairBillAddLessSetupLink"] == null ? null : List<RepairBillAddLessSetupLink>.from(json["repairBillAddLessSetupLink"]!.map((x) => RepairBillAddLessSetupLink.fromJson(x))),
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
    "workOrderNo": workOrderNo,
    "repairWorkQtydetLink": repairWorkQtydetLink == null ? null : List<dynamic>.from(repairWorkQtydetLink!.map((x) => x.toJson())),
    "repairBillAddLessSetupLink": repairBillAddLessSetupLink == null ? null : List<dynamic>.from(repairBillAddLessSetupLink!.map((x) => x.toJson())),
  };
}

class RepairBillAddLessSetupLink {
  int? id;
  int? repairWorkQtyMasId;
  String? workNo;
  int? addLessId;
  double? percentValue;
  double? amount;

  RepairBillAddLessSetupLink({
    this.id,
    this.repairWorkQtyMasId,
    this.workNo,
    this.addLessId,
    this.percentValue,
    this.amount,
  });

  factory RepairBillAddLessSetupLink.fromJson(Map<String, dynamic> json) => RepairBillAddLessSetupLink(
    id: json["id"],
    repairWorkQtyMasId: json["repairWorkQtyMasId"],
    workNo: json["workNo"],
    addLessId: json["addLessId"],
    percentValue: json["percentValue"],
    amount: json["amount"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "repairWorkQtyMasId": repairWorkQtyMasId,
    "workNo": workNo,
    "addLessId": addLessId,
    "percentValue": percentValue,
    "amount": amount,
  };
}

class RepairWorkQtydetLink {
  int? reqDetId;
  int? workOrderDetId;
  String? itemDesc;
  int? unit;
  double? qty;
  double? rate;
  double? amount;
  String? scaleName;

  RepairWorkQtydetLink({
    this.reqDetId,
    this.workOrderDetId,
    this.itemDesc,
    this.unit,
    this.qty,
    this.rate,
    this.amount,
    this.scaleName,
  });

  factory RepairWorkQtydetLink.fromJson(Map<String, dynamic> json) => RepairWorkQtydetLink(
    reqDetId: json["id"],
    workOrderDetId: json["repairWorkQtyMasId"],
    itemDesc: json["itemDescription"],
    unit: json["unit"],
    qty: json["qty"],
    rate: json["rate"],
    amount: json["amount"],
    scaleName: json["scaleName"],
  );

  Map<String, dynamic> toJson() => {
    "id": reqDetId,
    "repairWorkQtyMasId": workOrderDetId,
    "itemDescription": itemDesc,
    "unit": unit,
    "qty": qty,
    "rate": rate,
    "amount": amount,
    "scaleName": scaleName,
  };
}

