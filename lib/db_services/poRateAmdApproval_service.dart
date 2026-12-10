import '../db_helper/db_manager.dart';
import '../db_model/poRateAmdApproval_model.dart';


class PoRateAmdApproval_DetService {
  late DBManager _dbManager;

  PoRateAmdApproval_DetService() {
    _dbManager = DBManager();
  }

  PoRateAmd_DetTable_Save(
      List<PoRateAmdDetTableModel> transferAckDetTableModel) async {
    transferAckDetTableModel.forEach((element) async {
      return await _dbManager.insertData('poRateAmdApproveDetTableTable', element.PoRateAmdDetTableModelMap());
    });
  }

  PoRateAmd_DetTable_readAll() async {
    return _dbManager.readData('poRateAmdApproveDetTableTable');
  }


  PoRateAmd_DetTable_Update(
      List<PoRateAmdDetTableModel> transferAckDetTableModel) async {
    transferAckDetTableModel.forEach((element) async {
      return await _dbManager.TransAckUpdateTableIdwise('poRateAmdApproveDetTableTable', element.PoRateAmdDetTableModelMap());
    });
  }

  PoRateAmd_Det_deleteById(
      List<PoRateAmdDetTableModel> transferAckDetTableModel) async {
    transferAckDetTableModel.forEach((element) async {
      return await _dbManager.deleteDataById(
          'poRateAmdApproveDetTableTable', element.PoRateAmdDetTableModelMap());
    });
  }

  PoRateAmd_Dettable_delete() async {
    return await _dbManager.delete('poRateAmdApproveDetTableTable');
  }

  PoRateAmd_Dettable_OrderBy(
      List<PoRateAmdDetTableModel> transferAckDetTableModel) async {
    transferAckDetTableModel.forEach((element) async {
      return await _dbManager.orderBy(
          'poRateAmdApproveDetTableTable', element.PoRateAmdDetTableModelMap());
    });
  }


}
