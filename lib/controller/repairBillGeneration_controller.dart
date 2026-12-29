import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nicon/provider/repairBillGeneration_provider.dart';
import '../utilities/baseutitiles.dart';
import '../utilities/requestconstant.dart';

class RepairBillGenerationController extends GetxController{

  final EntrylistFrDate = TextEditingController();
  final EntrylistToDate = TextEditingController();
  final autoYearWiseNoController = TextEditingController();
  final repairbillentryDateController = TextEditingController();
  final billPaymentWkDateController = TextEditingController();
  final RemarksController = TextEditingController();

  int workid = 0;

  RxList main_entryList = [].obs;
  RxList repairBill_entryList = [].obs;

  RxString saveButton=RequestConstant.SUBMIT.obs;


  Future RepairBill_EntryList() async {
    repairBill_entryList.value=[];
    main_entryList.value=[];
    final value = await RepairBillGenerationProvider.getRepairBillEntry_List(
        EntrylistFrDate.text,
        EntrylistToDate.text);
    if (value != null) {
      if(value.success==true){
        if(value.result!.isNotEmpty){
          repairBill_entryList.value = value.result!;
          main_entryList.value = value.result!;

        }
        else {
          BaseUtitiles.showToast(RequestConstant.NORECORD_FOUND);
        }
      }else {
        BaseUtitiles.showToast(value.message ?? 'Something went wrong..');
      }
    } else {
      BaseUtitiles.showToast("Something Went Wrong...");
    }
  }

  Future<bool> EntryList_DeleteApi(int WorkId,status) async {
    return RepairBillGenerationProvider.entryList_deleteAPI(WorkId,status);
  }


  Future DeleteAlert(BuildContext context, int index,status ) async {
    return await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Alert!'),
        content: Text('Do you want to Delete?'),
        actions: [
          Container(
            margin: EdgeInsets.only(left: 20, right: 20),
            child: IntrinsicHeight(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text("Cancel",
                            style: TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                                fontSize: RequestConstant.Lable_Font_SIZE))),
                  ),
                  VerticalDivider(
                    color: Colors.grey.shade400, //color of divider
                    width: 5, //width space of divider
                    thickness: 2, //thickness of divier line
                    indent: 15, //Spacing at the top of divider.
                    endIndent: 15, //Spacing at the bottom of divider.
                  ),
                  Expanded(
                    child: TextButton(
                        onPressed: () async {
                          bool result = await EntryList_DeleteApi(
                              repairBill_entryList[index].id,status);
                          if (result) {
                            repairBill_entryList.removeAt(index);
                            Navigator.of(context).pop();
                          } else {
                            Navigator.of(context).pop();
                          }
                        },
                        child: Text("Delete",
                            style: TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                                fontSize: RequestConstant.Lable_Font_SIZE))),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

}