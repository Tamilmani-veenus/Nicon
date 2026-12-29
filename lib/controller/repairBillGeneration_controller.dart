import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:nicon/provider/repairWorkOrder_provider.dart';

import '../utilities/baseutitiles.dart';
import '../utilities/requestconstant.dart';

class RepairBillGenerationController extends GetxController{

  final EntrylistFrDate = TextEditingController();
  final EntrylistToDate = TextEditingController();

  RxList main_entryList = [].obs;
  RxList repairBill_entryList = [].obs;

  RxString saveButton=RequestConstant.SUBMIT.obs;


  Future RepairBill_EntryList() async {
    repairBill_entryList.value=[];
    main_entryList.value=[];
    // final value = await RepairWorkOrderProvider.getBillDirectEntry_List(
    //     EntrylistFrDate.text,
    //     EntrylistToDate.text);
    // if (value != null) {
    //   if(value.success==true){
    //     if(value.result!.isNotEmpty){
    //       repairBill_entryList.value = value.result!;
    //       main_entryList.value = value.result!;
    //
    //     }
    //     else {
    //       BaseUtitiles.showToast(RequestConstant.NORECORD_FOUND);
    //     }
    //   }else {
    //     BaseUtitiles.showToast(value.message ?? 'Something went wrong..');
    //   }
    // } else {
    //   BaseUtitiles.showToast("Something Went Wrong...");
    // }
  }
}