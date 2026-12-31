import 'dart:convert';

RepairBillSaveRes repairBillSaveResFromJson(String str) => RepairBillSaveRes.fromJson(json.decode(str));

String repairBillSaveResToJson(RepairBillSaveRes data) => json.encode(data.toJson());

class RepairBillSaveRes {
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
  String? verifyDt;
  int? approvedBy;
  String? approveStatus;
  String? approveDt;
  String? createdByName;
  String? verifyByName;
  String? approveByName;
  String? projectName;
  String? siteName;
  String? supplierName;
  String? status;
  List<RepairWorkQtydetLink>? repairWorkQtydetLink;
  List<RepairBillAddLessSetupLink>? repairBillAddLessSetupLink;

  RepairBillSaveRes({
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

  factory RepairBillSaveRes.fromJson(Map<String, dynamic> json) => RepairBillSaveRes(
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
    repairWorkQtydetLink: json["repairWorkQtydetLink"] == null ? null : List<RepairWorkQtydetLink>.from(json["repairWorkQtydetLink"]!.map((x) => RepairWorkQtydetLink.fromJson(x))),
    repairBillAddLessSetupLink: json["repairBillAddLessSetupLink"] == null ? null : List<RepairBillAddLessSetupLink>.from(json["repairBillAddLessSetupLink"]!.map((x) => RepairBillAddLessSetupLink.fromJson(x))),
  );

  Map<String, dynamic> toJson() {
    final data = {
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
      "repairWorkQtydetLink": repairWorkQtydetLink == null ? null : List<
          dynamic>.from(repairWorkQtydetLink!.map((x) => x.toJson())),
      "repairBillAddLessSetupLink": repairBillAddLessSetupLink == null
          ? null
          : List<dynamic>.from(
          repairBillAddLessSetupLink!.map((x) => x.toJson())),
    };
    data.removeWhere((key, value) => value == null);

    return data;
  }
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
  int? id;
  int? repairWorkQtyMasId;
  String? itemDescription;
  int? unit;
  double? qty;
  double? rate;
  double? amount;
  String? scaleName;

  RepairWorkQtydetLink({
    this.id,
    this.repairWorkQtyMasId,
    this.itemDescription,
    this.unit,
    this.qty,
    this.rate,
    this.amount,
    this.scaleName,
  });

  factory RepairWorkQtydetLink.fromJson(Map<String, dynamic> json) => RepairWorkQtydetLink(
    id: json["id"],
    repairWorkQtyMasId: json["repairWorkQtyMasId"],
    itemDescription: json["itemDescription"],
    unit: json["unit"],
    qty: json["qty"],
    rate: json["rate"],
    amount: json["amount"],
    scaleName: json["scaleName"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "repairWorkQtyMasId": repairWorkQtyMasId,
    "itemDescription": itemDescription,
    "unit": unit,
    "qty": qty,
    "rate": rate,
    "amount": amount,
    "scaleName": scaleName,
  };
}

