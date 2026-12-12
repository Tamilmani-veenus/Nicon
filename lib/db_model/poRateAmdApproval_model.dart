class PoRateAmdDetTableModel{
  int? detId;
  int? amDetId;
  int? itemId;
  String? itemName;
  int? scale;
  String? scaleName;
  double? poRate;
  double? SGSTPer;
  double? CGSTPer;
  double? IGSTPer;
  double? AMDRate;
  double? discPer;
  double? SGSTPercentage;
  double? CGSTPercentage;
  double? IGSTPercentage;
  bool? gstCheck;

  PoRateAmdDetTableModelMap() {
    var mapping = Map<String, dynamic>();

    mapping['detId'] = detId != null ? detId : null;
    mapping['amDetId'] = amDetId != null ? amDetId : null;
    mapping['itemName'] = itemName != null ? itemName : null;
    mapping['itemId'] = itemId != null ? itemId : null;
    mapping['scale'] = scale != null ? scale : null;
    mapping['scaleName'] = scaleName != null ? scaleName : null;
    mapping['poRate'] = poRate != null ? poRate : null;
    mapping['SGSTPer'] = SGSTPer != null ? SGSTPer : null;
    mapping['CGSTPer'] = CGSTPer != null ? CGSTPer : null;
    mapping['IGSTPer'] = IGSTPer != null ? IGSTPer : null;
    mapping['AMDRate'] = AMDRate != null ? AMDRate : null;
    mapping['discPer'] = discPer != null ? discPer : null;
    mapping['SGSTPercentage'] = SGSTPercentage != null ? SGSTPercentage : null;
    mapping['CGSTPercentage'] = CGSTPercentage != null ? CGSTPercentage : null;
    mapping['IGSTPercentage'] = IGSTPercentage != null ? IGSTPercentage : null;
    mapping['gstCheck'] = gstCheck != null ? gstCheck : null;
    return mapping;
  }
}
