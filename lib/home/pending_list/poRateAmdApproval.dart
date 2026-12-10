import 'dart:io';

import 'package:flutter/services.dart';
import '../../../../utilities/requestconstant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app_theme/app_colors.dart';
import '../../../constants/ui_constant/icons_const.dart';
import '../../controller/poRateAmdController.dart';
import '../../utilities/baseutitiles.dart';
import '../../utilities/common_date_fields.dart';

class PORateAmdEntryScreen extends StatefulWidget {
  final String heading;

  const PORateAmdEntryScreen({Key? key,required this.heading}) : super(key: key);

  @override
  State<PORateAmdEntryScreen> createState() => _PORateAmdEntryScreenState();
}

class _PORateAmdEntryScreenState extends State<PORateAmdEntryScreen> {
  PoRateAmdController poRateAmdController = Get.put(PoRateAmdController());

  @override
  void initState() {
    var duration = const Duration(seconds: 0);
    Future.delayed(duration, () async {
      poRateAmdController.poId.value=0;
      if(poRateAmdController.saveButton.value == RequestConstant.APPROVAL){
        poRateAmdController.poRateAmdMasList.forEach((element) {
          poRateAmdController.poId.value=element.purOrdmasId;
          poRateAmdController.amdNoController.text=element.purAmdno;
          poRateAmdController.selectedProjectId.value = element.projectid;
          poRateAmdController.projectController.text=element.projectName.toString();
          poRateAmdController.selectedSiteId.value = element.siteid;
          poRateAmdController.siteController.text=element.siteName.toString();
          poRateAmdController.supplierController.text=element.supplierName;
          poRateAmdController.poNoController.text=element.purOrdNo;
          poRateAmdController.poDateController.text = element.purOrdDate;
          poRateAmdController.amdDateControlelr.text = element.amdDate;
          poRateAmdController.amdTypeController.text = "DIRECT";
          poRateAmdController.remarksController.text = element.remarks;
        });
      }
    });
    super.initState();
  }

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus &&
            currentFocus.focusedChild != null) {
          FocusManager.instance.primaryFocus?.unfocus();
        }
      },
      child: SafeArea( top: false,
        child: Scaffold(
          bottomNavigationBar: Container(
            height: BaseUtitiles.getheightofPercentage(context, 4),
            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                InkWell(
                    child: Container(
                      margin: EdgeInsets.only(left: 20, right: 20),
                      height: BaseUtitiles.getheightofPercentage(context, 4),
                      width: BaseUtitiles.getWidthtofPercentage(context, 25),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          color: Theme.of(context).primaryColor),
                      alignment: Alignment.center,
                      child: Text(poRateAmdController.saveButton.value,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: RequestConstant.Lable_Font_SIZE,
                            color: Colors.white),
                      ),
                    ),
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        SubmitAlert(context);

                      }
                    }
                ),
              ],
            ),
          ),
          body: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child:
              Stack(
                children: [
                  Column(
                    children: <Widget>[
                      SizedBox(height: 40),
                      Container(
                        margin: EdgeInsets.only(left: 15, right: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              widget.heading,
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold),
                            ),
                            TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: Text(
                                  "Back",
                                  style: TextStyle(color: Colors.grey, fontSize: 18),
                                ))
                          ],
                        ),
                      ),

                      Container(
                        margin: EdgeInsets.only(top: 5, left: 10),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            side: BorderSide(color: Colors.white70, width: 1),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 3,
                          child: Padding(
                            padding:
                            const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                            child: TextFormField(
                              readOnly: true,
                              controller: poRateAmdController.amdNoController,
                              cursorColor: Colors.black,
                              style: TextStyle(color: Colors.black),
                              decoration: const InputDecoration(
                                contentPadding: EdgeInsets.zero,
                                border: InputBorder.none,
                                labelText: "Amendment No",
                                labelStyle: TextStyle(
                                    color: Colors.grey,
                                    fontSize: RequestConstant.Lable_Font_SIZE),
                                prefixIconConstraints:
                                BoxConstraints(minWidth: 0, minHeight: 0),
                                prefixIcon: Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 8, horizontal: 8),
                                    child: ConstIcons.requestNo),
                              ),
                            ),
                          ),
                        ),
                      ),

                      Container(
                        margin: EdgeInsets.only(top: 5, left: 10, right: 10),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            side: BorderSide(color: Colors.white70, width: 1),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 3,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                            child: TextFormField(
                              readOnly: true,
                              controller: poRateAmdController.projectController,
                              cursorColor: Colors.black,
                              style: const TextStyle(color: Colors.black),
                              decoration: const InputDecoration(
                                contentPadding: EdgeInsets.zero,
                                border: InputBorder.none,
                                labelText: "Project Name",
                                labelStyle: TextStyle(
                                    color: Colors.grey,
                                    fontSize: RequestConstant.Lable_Font_SIZE),
                                prefixIconConstraints:
                                BoxConstraints(minWidth: 0, minHeight: 0),
                                prefixIcon: Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 8, horizontal: 8),
                                    child: ConstIcons.projectName
                                ),
                              ),
                              onTap: () {
                              },
                              validator: (value) {
                                if (value!.isEmpty || value == "--Select--") {
                                  return '\u26A0 Required.';
                                }
                                return null;
                              },

                            ),
                          ),
                        ),
                      ),

                      Container(
                        margin: EdgeInsets.only(top: 5, left: 10, right: 10),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            side: BorderSide(color: Colors.white70, width: 1),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 3,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                            child: TextFormField(
                              readOnly: true,
                              controller: poRateAmdController.siteController,
                              cursorColor: Colors.black,
                              style: TextStyle(color: Colors.black),
                              decoration: const InputDecoration(
                                contentPadding: EdgeInsets.zero,
                                border: InputBorder.none,
                                labelText: "Site Name",
                                labelStyle: TextStyle(
                                    color: Colors.grey,
                                    fontSize: RequestConstant.Lable_Font_SIZE),
                                prefixIconConstraints:
                                BoxConstraints(minWidth: 0, minHeight: 0),
                                prefixIcon: Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 8, horizontal: 8),
                                    child: ConstIcons.siteName
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      Container(
                        margin: EdgeInsets.only(top: 5, left: 10, right: 10),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            side: BorderSide(color: Colors.white70, width: 1),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 3,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                            child: TextFormField(
                              autovalidateMode: AutovalidateMode.always,
                              readOnly: true,
                              controller: poRateAmdController.supplierController,
                              cursorColor: Colors.black,
                              style: TextStyle(color: Colors.black),
                              decoration: const InputDecoration(
                                contentPadding: EdgeInsets.zero,
                                border: InputBorder.none,
                                labelText: "Supplier Name",
                                labelStyle: TextStyle(
                                    color: Colors.grey,
                                    fontSize: RequestConstant.Lable_Font_SIZE),
                                prefixIconConstraints:
                                BoxConstraints(minWidth: 0, minHeight: 0),
                                prefixIcon: Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 8, horizontal: 8),
                                    child: ConstIcons.supplierName
                                ),
                              ),
                              validator: (value) {
                                if (value!.isEmpty || value == "--SELECT--") {
                                  return '\u26A0 ${RequestConstant.VALIDATE}';
                                }
                                return null;
                              },

                            ),
                          ),
                        ),
                      ),

                      Container(
                        margin: EdgeInsets.only(top: 5, left: 10, right: 10),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            side: BorderSide(color: Colors.white70, width: 1),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 3,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                            child: TextFormField(
                              autovalidateMode: AutovalidateMode.always,
                              readOnly: true,
                              controller: poRateAmdController.poNoController,
                              cursorColor: Colors.black,
                              style: TextStyle(color: Colors.black),
                              decoration: const InputDecoration(
                                contentPadding: EdgeInsets.zero,
                                border: InputBorder.none,
                                labelText: "PO No",
                                labelStyle: TextStyle(
                                    color: Colors.grey,
                                    fontSize: RequestConstant.Lable_Font_SIZE),
                                prefixIconConstraints:
                                BoxConstraints(minWidth: 0, minHeight: 0),
                                prefixIcon: Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 8, horizontal: 8),
                                    child: ConstIcons.nos
                                ),
                              ),
                              validator: (value) {
                                if (value!.isEmpty || value == "--SELECT--") {
                                  return '\u26A0 ${RequestConstant.VALIDATE}';
                                }
                                return null;
                              },

                            ),
                          ),
                        ),
                      ),

                      Container(
                        margin: EdgeInsets.only(top: 5, left: 10, right: 10),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            side: BorderSide(color: Colors.white70, width: 1),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 3,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                            child: TextFormField(
                              autovalidateMode: AutovalidateMode.always,
                              readOnly: true,
                              controller: poRateAmdController.poDateController,
                              cursorColor: Colors.black,
                              style: TextStyle(color: Colors.black),
                              decoration: const InputDecoration(
                                contentPadding: EdgeInsets.zero,
                                border: InputBorder.none,
                                labelText: "PO Date",
                                labelStyle: TextStyle(
                                    color: Colors.grey,
                                    fontSize: RequestConstant.Lable_Font_SIZE),
                                prefixIconConstraints:
                                BoxConstraints(minWidth: 0, minHeight: 0),
                                prefixIcon: Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 8, horizontal: 8),
                                    child: ConstIcons.date
                                ),
                              ),
                              validator: (value) {
                                if (value!.isEmpty || value == "--SELECT--") {
                                  return '\u26A0 ${RequestConstant.VALIDATE}';
                                }
                                return null;
                              },
                            ),
                          ),
                        ),
                      ),

                      CommonDateFields(
                        date1: CommonDateFieldConfig(
                          title: "Amendment Date",
                          value: poRateAmdController.amdDateControlelr.text,
                          controller: poRateAmdController.amdDateControlelr,
                          selectable: true,
                          initialDate: DateTime.tryParse(
                              poRateAmdController.amdDateControlelr.text) ??
                              DateTime.now(),
                          firstDate: DateTime(2000),
                          lastDate: DateTime.now(),
                          onChanged: (date) {
                            setState(() {
                              poRateAmdController.amdDateControlelr.text =
                                  CommonDateUtils.formatApiDate(date);
                            });
                          },
                        ),
                      ),

                      Container(
                        margin: EdgeInsets.only(top: 5, left: 10, right: 10),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            side: BorderSide(color: Colors.white70, width: 1),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 3,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                            child: TextFormField(
                              autovalidateMode: AutovalidateMode.always,
                              readOnly: true,
                              controller: poRateAmdController.amdTypeController,
                              cursorColor: Colors.black,
                              style: TextStyle(color: Colors.black),
                              decoration: const InputDecoration(
                                contentPadding: EdgeInsets.zero,
                                border: InputBorder.none,
                                labelText: "Amendment Type",
                                labelStyle: TextStyle(
                                    color: Colors.grey,
                                    fontSize: RequestConstant.Lable_Font_SIZE),
                                prefixIconConstraints:
                                BoxConstraints(minWidth: 0, minHeight: 0),
                                prefixIcon: Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 8, horizontal: 8),
                                    child: ConstIcons.types
                                ),
                              ),
                              validator: (value) {
                                if (value!.isEmpty || value == "--SELECT--") {
                                  return '\u26A0 ${RequestConstant.VALIDATE}';
                                }
                                return null;
                              },

                            ),
                          ),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5, left: 10, right: 10),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            side: BorderSide(color: Colors.white70, width: 1),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 3,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                            child: TextFormField(
                              autovalidateMode: AutovalidateMode.always,
                              readOnly: true,
                              controller: poRateAmdController.remarksController,
                              cursorColor: Colors.black,
                              style: TextStyle(color: Colors.black),
                              decoration: const InputDecoration(
                                contentPadding: EdgeInsets.zero,
                                border: InputBorder.none,
                                labelText: "Remarks",
                                labelStyle: TextStyle(
                                    color: Colors.grey,
                                    fontSize: RequestConstant.Lable_Font_SIZE),
                                prefixIconConstraints:
                                BoxConstraints(minWidth: 0, minHeight: 0),
                                prefixIcon: Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 8, horizontal: 8),
                                    child: ConstIcons.remarks
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Visibility(
                      // visible: poRateAmdController.poRateAmdDetList.value.isEmpty ? false : true,
                      child: SizedBox(
                        height: BaseUtitiles.getheightofPercentage(context, 100),
                        child: DraggableScrollableSheet(
                          minChildSize: 0.1,
                          maxChildSize: 0.9,
                          initialChildSize: 0.3,
                          builder: (BuildContext context,
                              ScrollController scrollController) {
                            return Container(
                              decoration: const BoxDecoration(
                                color: Setmybackground,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(40.0),
                                  topRight: Radius.circular(40.0),
                                ),
                              ),
                              child: Stack(
                                children: [
                                  SingleChildScrollView(
                                    controller: scrollController,
                                    child: Column(
                                      children: [
                                        const SizedBox(height: 5),
                                        Container(
                                            margin: const EdgeInsets.only(top: 10, bottom: 10),
                                            child: ListDetails(context, scrollController)
                                          ),
                                      ],
                                    ),
                                  ),
                                  IgnorePointer(
                                    child: Container(
                                      decoration: const BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(40.0),
                                          topRight: Radius.circular(40.0),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(top: 20, bottom: 20),
                                            height: 5,
                                            width: 60,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                BorderRadius.circular(10),
                                                color: Colors.grey),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),

                      )),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget ListDetails(context, scrollController) {
    return SingleChildScrollView(
      controller: scrollController,
      child: Column(
        children: [
          SizedBox(height: BaseUtitiles.getheightofPercentage(context, 4)),
          Container(
            margin: const EdgeInsets.only(top: 10, left: 4, bottom: 10, right: 4),
            height: BaseUtitiles.getheightofPercentage(context, 80),
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: poRateAmdController.readListdata.length,
              itemBuilder: (BuildContext context, int index) {
                poRateAmdController.textControllersInitiate();
                return Card(
                  color: Colors.white,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(left: 5, top: 10),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                poRateAmdController.readListdata.value[index].materialName,
                                textAlign: TextAlign.left,
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: RequestConstant.Dropdown_Font_SIZE,
                                    color: Theme.of(context).primaryColor),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 10,left: 3,bottom: 10,right: 3),
                        child: Row(
                          children: <Widget>[
                            const Expanded(
                              flex: 3,
                              child: Text(
                                "Transfer Qty",
                              ),
                            ),
                            Expanded(
                                flex: 4,
                                child: Container(
                                  margin: const EdgeInsets.only(
                                      right: 11),
                                  height: BaseUtitiles
                                      .getheightofPercentage(
                                      context, 4),
                                  child: TextFormField(
                                      readOnly: true,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold),
                                      // controller: poRateAmdController.transferQtyListController[index],
                                      textAlign: TextAlign.center,
                                      decoration: InputDecoration(
                                        contentPadding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0,0.0),
                                        focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                            borderRadius: const BorderRadius.all(
                                                Radius.circular(10))),
                                        enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                            borderRadius: const BorderRadius.all(
                                                Radius.circular(10))),
                                      ),
                                      onChanged:(value){

                                      }
                                  ),
                                )),
                            const Expanded(
                              flex: 2,
                              child: Text(
                                "Ack Qty",
                              ),
                            ),
                            Expanded(
                              flex: 4,
                              child: Container(
                                  margin: const EdgeInsets.only(left: 8),
                                  height: BaseUtitiles
                                      .getheightofPercentage(
                                      context, 4),
                                  child: TextFormField(
                                      // onTap: (){
                                      //   if(poRateAmdController.ackQtyListController[index].text != "" && poRateAmdController.ackQtyListController[index].text != "0" && transferAcknowController.ackQtyListController[index].text != "0.0"){
                                      //     // return;
                                      //   } else {
                                      //     poRateAmdController.ackQtyListController[index].text = "";
                                      //   }
                                      // },
                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                      // controller:  poRateAmdController.ackQtyListController[index],
                                      cursorColor: Theme.of(context).primaryColor,
                                      keyboardType: Platform.isAndroid ? TextInputType.numberWithOptions(decimal: true) : TextInputType.text,

                                      inputFormatters: [
                                        TextInputFormatter.withFunction((oldValue, newValue) {
                                          return RegExp(r'^\d*\.?\d{0,2}$').hasMatch(newValue.text)
                                              ? newValue
                                              : oldValue;
                                        }),
                                      ],
                                      textAlign: TextAlign.center,
                                      decoration: InputDecoration(
                                        contentPadding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0,0.0),
                                        focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                            borderRadius: const BorderRadius.all(Radius.circular(10))),
                                        enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                            borderRadius: const BorderRadius.all(Radius.circular(10))),
                                      ),
                                      onChanged:(value){
                                        setState(() {
                                          // transferAcknowController.clickEdit();
                                        });
                                      }

                                  )
                              ),
                            )
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 10,left: 3,bottom: 10,right: 3),
                        child: Row(
                          children: <Widget>[
                            const Expanded(
                              flex: 3,
                              child: Text(
                                "Transfer Qty",
                              ),
                            ),
                            Expanded(
                                flex: 4,
                                child: Container(
                                  margin: const EdgeInsets.only(
                                      right: 11),
                                  height: BaseUtitiles
                                      .getheightofPercentage(
                                      context, 4),
                                  child: TextFormField(
                                      readOnly: true,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold),
                                      // controller: poRateAmdController.transferQtyListController[index],
                                      textAlign: TextAlign.center,
                                      decoration: InputDecoration(
                                        contentPadding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0,0.0),
                                        focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                            borderRadius: const BorderRadius.all(
                                                Radius.circular(10))),
                                        enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                            borderRadius: const BorderRadius.all(
                                                Radius.circular(10))),
                                      ),
                                      onChanged:(value){

                                      }
                                  ),
                                )),
                            const Expanded(
                              flex: 2,
                              child: Text(
                                "Ack Qty",
                              ),
                            ),
                            Expanded(
                              flex: 4,
                              child: Container(
                                  margin: const EdgeInsets.only(left: 8),
                                  height: BaseUtitiles
                                      .getheightofPercentage(
                                      context, 4),
                                  child: TextFormField(
                                      // onTap: (){
                                      //   if(poRateAmdController.ackQtyListController[index].text != "" && poRateAmdController.ackQtyListController[index].text != "0" && transferAcknowController.ackQtyListController[index].text != "0.0"){
                                      //     // return;
                                      //   } else {
                                      //     poRateAmdController.ackQtyListController[index].text = "";
                                      //   }
                                      // },
                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                      // controller:  poRateAmdController.ackQtyListController[index],
                                      cursorColor: Theme.of(context).primaryColor,
                                      keyboardType: Platform.isAndroid ? TextInputType.numberWithOptions(decimal: true) : TextInputType.text,

                                      inputFormatters: [
                                        TextInputFormatter.withFunction((oldValue, newValue) {
                                          return RegExp(r'^\d*\.?\d{0,2}$').hasMatch(newValue.text)
                                              ? newValue
                                              : oldValue;
                                        }),
                                      ],
                                      textAlign: TextAlign.center,
                                      decoration: InputDecoration(
                                        contentPadding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0,0.0),
                                        focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                            borderRadius: const BorderRadius.all(Radius.circular(10))),
                                        enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                            borderRadius: const BorderRadius.all(Radius.circular(10))),
                                      ),
                                      onChanged:(value){
                                        setState(() {
                                          // transferAcknowController.clickEdit();
                                        });
                                      }

                                  )
                              ),
                            )
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 10,left: 3,bottom: 10,right: 3),
                        child: Row(
                          children: <Widget>[
                            const Expanded(
                              flex: 3,
                              child: Text(
                                "Transfer Qty",
                              ),
                            ),
                            Expanded(
                                flex: 4,
                                child: Container(
                                  margin: const EdgeInsets.only(
                                      right: 11),
                                  height: BaseUtitiles
                                      .getheightofPercentage(
                                      context, 4),
                                  child: TextFormField(
                                      readOnly: true,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold),
                                      // controller: poRateAmdController.transferQtyListController[index],
                                      textAlign: TextAlign.center,
                                      decoration: InputDecoration(
                                        contentPadding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0,0.0),
                                        focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                            borderRadius: const BorderRadius.all(
                                                Radius.circular(10))),
                                        enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                            borderRadius: const BorderRadius.all(
                                                Radius.circular(10))),
                                      ),
                                      onChanged:(value){

                                      }
                                  ),
                                )),
                            const Expanded(
                              flex: 2,
                              child: Text(
                                "Ack Qty",
                              ),
                            ),
                            Expanded(
                              flex: 4,
                              child: Container(
                                  margin: const EdgeInsets.only(left: 8),
                                  height: BaseUtitiles
                                      .getheightofPercentage(
                                      context, 4),
                                  child: TextFormField(
                                      // onTap: (){
                                      //   if(poRateAmdController.ackQtyListController[index].text != "" && poRateAmdController.ackQtyListController[index].text != "0" && transferAcknowController.ackQtyListController[index].text != "0.0"){
                                      //     // return;
                                      //   } else {
                                      //     poRateAmdController.ackQtyListController[index].text = "";
                                      //   }
                                      // },
                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                      // controller:  poRateAmdController.ackQtyListController[index],
                                      cursorColor: Theme.of(context).primaryColor,
                                      keyboardType: Platform.isAndroid ? TextInputType.numberWithOptions(decimal: true) : TextInputType.text,

                                      inputFormatters: [
                                        TextInputFormatter.withFunction((oldValue, newValue) {
                                          return RegExp(r'^\d*\.?\d{0,2}$').hasMatch(newValue.text)
                                              ? newValue
                                              : oldValue;
                                        }),
                                      ],
                                      textAlign: TextAlign.center,
                                      decoration: InputDecoration(
                                        contentPadding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0,0.0),
                                        focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                            borderRadius: const BorderRadius.all(Radius.circular(10))),
                                        enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                            borderRadius: const BorderRadius.all(Radius.circular(10))),
                                      ),
                                      onChanged:(value){
                                        setState(() {
                                          // transferAcknowController.clickEdit();
                                        });
                                      }

                                  )
                              ),
                            )
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 10,left: 3,bottom: 10,right: 3),
                        child: Row(
                          children: <Widget>[
                            const Expanded(
                              flex: 3,
                              child: Text(
                                "Transfer Qty",
                              ),
                            ),
                            Expanded(
                                flex: 4,
                                child: Container(
                                  margin: const EdgeInsets.only(
                                      right: 11),
                                  height: BaseUtitiles
                                      .getheightofPercentage(
                                      context, 4),
                                  child: TextFormField(
                                      readOnly: true,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold),
                                      // controller: poRateAmdController.transferQtyListController[index],
                                      textAlign: TextAlign.center,
                                      decoration: InputDecoration(
                                        contentPadding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0,0.0),
                                        focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                            borderRadius: const BorderRadius.all(
                                                Radius.circular(10))),
                                        enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                            borderRadius: const BorderRadius.all(
                                                Radius.circular(10))),
                                      ),
                                      onChanged:(value){

                                      }
                                  ),
                                )),
                            const Expanded(
                              flex: 2,
                              child: Text(
                                "Ack Qty",
                              ),
                            ),
                            Expanded(
                              flex: 4,
                              child: Container(
                                  margin: const EdgeInsets.only(left: 8),
                                  height: BaseUtitiles
                                      .getheightofPercentage(
                                      context, 4),
                                  child: TextFormField(
                                      // onTap: (){
                                      //   if(poRateAmdController.ackQtyListController[index].text != "" && poRateAmdController.ackQtyListController[index].text != "0" && transferAcknowController.ackQtyListController[index].text != "0.0"){
                                      //     // return;
                                      //   } else {
                                      //     poRateAmdController.ackQtyListController[index].text = "";
                                      //   }
                                      // },
                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                      // controller:  poRateAmdController.ackQtyListController[index],
                                      cursorColor: Theme.of(context).primaryColor,
                                      keyboardType: Platform.isAndroid ? TextInputType.numberWithOptions(decimal: true) : TextInputType.text,

                                      inputFormatters: [
                                        TextInputFormatter.withFunction((oldValue, newValue) {
                                          return RegExp(r'^\d*\.?\d{0,2}$').hasMatch(newValue.text)
                                              ? newValue
                                              : oldValue;
                                        }),
                                      ],
                                      textAlign: TextAlign.center,
                                      decoration: InputDecoration(
                                        contentPadding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0,0.0),
                                        focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                            borderRadius: const BorderRadius.all(Radius.circular(10))),
                                        enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                            borderRadius: const BorderRadius.all(Radius.circular(10))),
                                      ),
                                      onChanged:(value){
                                        setState(() {
                                          // transferAcknowController.clickEdit();
                                        });
                                      }

                                  )
                              ),
                            )
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 10,left: 3,bottom: 10,right: 3),
                        child: Row(
                          children: <Widget>[
                            const Expanded(
                              flex: 3,
                              child: Text(
                                "Transfer Qty",
                              ),
                            ),
                            Expanded(
                                flex: 4,
                                child: Container(
                                  margin: const EdgeInsets.only(
                                      right: 11),
                                  height: BaseUtitiles
                                      .getheightofPercentage(
                                      context, 4),
                                  child: TextFormField(
                                      readOnly: true,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold),
                                      // controller: poRateAmdController.transferQtyListController[index],
                                      textAlign: TextAlign.center,
                                      decoration: InputDecoration(
                                        contentPadding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0,0.0),
                                        focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                            borderRadius: const BorderRadius.all(
                                                Radius.circular(10))),
                                        enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                            borderRadius: const BorderRadius.all(
                                                Radius.circular(10))),
                                      ),
                                      onChanged:(value){

                                      }
                                  ),
                                )),
                            const Expanded(
                              flex: 2,
                              child: Text(
                                "Ack Qty",
                              ),
                            ),
                            Expanded(
                              flex: 4,
                              child: Container(
                                  margin: const EdgeInsets.only(left: 8),
                                  height: BaseUtitiles
                                      .getheightofPercentage(
                                      context, 4),
                                  child: TextFormField(
                                      // onTap: (){
                                      //   if(poRateAmdController.ackQtyListController[index].text != "" && poRateAmdController.ackQtyListController[index].text != "0" && transferAcknowController.ackQtyListController[index].text != "0.0"){
                                      //     // return;
                                      //   } else {
                                      //     poRateAmdController.ackQtyListController[index].text = "";
                                      //   }
                                      // },
                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                      // controller:  poRateAmdController.ackQtyListController[index],
                                      cursorColor: Theme.of(context).primaryColor,
                                      keyboardType: Platform.isAndroid ? TextInputType.numberWithOptions(decimal: true) : TextInputType.text,

                                      inputFormatters: [
                                        TextInputFormatter.withFunction((oldValue, newValue) {
                                          return RegExp(r'^\d*\.?\d{0,2}$').hasMatch(newValue.text)
                                              ? newValue
                                              : oldValue;
                                        }),
                                      ],
                                      textAlign: TextAlign.center,
                                      decoration: InputDecoration(
                                        contentPadding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0,0.0),
                                        focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                            borderRadius: const BorderRadius.all(Radius.circular(10))),
                                        enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                            borderRadius: const BorderRadius.all(Radius.circular(10))),
                                      ),
                                      onChanged:(value){
                                        setState(() {
                                          // transferAcknowController.clickEdit();
                                        });
                                      }

                                  )
                              ),
                            )
                          ],
                        ),
                      ),

                    ],
                  ),
                );

              },
            ),
          ),
        ],
      ),
    );
  }


  // Widget ListDetails(context, scrollController) {
  //   return SingleChildScrollView(
  //     controller: scrollController,
  //     child: Column(
  //       children: [
  //         SizedBox(
  //           height: BaseUtitiles.getheightofPercentage(context, 4),
  //         ),
  //
  //         Container(
  //           margin: const EdgeInsets.only(
  //               top: 10, left: 4, bottom: 10, right: 4),
  //           height: BaseUtitiles.getheightofPercentage(context, 80),
  //
  //           child: Obx(() => ListView.builder(
  //             physics: const BouncingScrollPhysics(),
  //             padding: EdgeInsets.zero,
  //
  //             itemCount: poQtyAmdController
  //                 .poQtyAmdDetList.length,
  //
  //             itemBuilder: (BuildContext context, int index) {
  //
  //               final item = poQtyAmdController
  //                   .poQtyAmdDetList[index];
  //
  //               return Card(
  //                 color: Colors.white,
  //                 child: Column(
  //                   mainAxisAlignment: MainAxisAlignment.spaceAround,
  //                   children: [
  //
  //                     // MATERIAL NAME + SCALE
  //                     Container(
  //                       margin: const EdgeInsets.only(left: 5, top: 10, right: 5),
  //                       child: Row(
  //                         children: [
  //                           Expanded(
  //                             child: Text(
  //                               "${item.materialName ?? ""} (${item.scaleName ?? ""})",
  //                               textAlign: TextAlign.left,
  //                               style: TextStyle(
  //                                 fontWeight: FontWeight.bold,
  //                                 fontSize: RequestConstant.Dropdown_Font_SIZE,
  //                                 color: Theme.of(context).primaryColor,
  //                               ),
  //                             ),
  //                           ),
  //                           if(widget.againstType == "DIRECT")
  //                             IconButton(
  //                               padding: EdgeInsets.zero,
  //                               constraints: const BoxConstraints(),
  //                               onPressed: () async {
  //                                 await poQtyAmdController.getPoQtyAmdInwList(
  //                                   poQtyAmdController.poQtyAmdMasList[0].purOrdMasId,
  //                                   item.purOrdDetId,
  //                                   item.materialid,
  //                                 );
  //                                 await poQtyAmdController.getPOQtyAmdInwImgList(poQtyAmdController.poQtyAmdInwList[0].materialInwardMasId);
  //                                 if (context.mounted &&
  //                                     poQtyAmdController.poQtyAmdInwList.isNotEmpty) {
  //                                   showInwardDetailsDialog(context, item);
  //                                 }
  //                               },
  //                               icon: Icon(
  //                                 Icons.search_rounded,
  //                                 color: Theme.of(context).primaryColor,
  //                                 size: 23,
  //                               ),
  //                             ),
  //                         ],
  //                       ),
  //                     ),
  //
  //                     // PO QTY AND INW QTY
  //                     Container(
  //                       margin: const EdgeInsets.only(
  //                           top: 10, left: 8, bottom: 10, right: 3),
  //
  //                       child: Row(
  //                         children: [
  //
  //                           // PO QTY
  //                           const Expanded(
  //                             flex: 2,
  //                             child: Text("PO Qty"),
  //                           ),
  //
  //                           Expanded(
  //                             flex: 4,
  //                             child: Container(
  //                               margin: const EdgeInsets.only(right: 11),
  //                               height: BaseUtitiles
  //                                   .getheightofPercentage(context, 4),
  //
  //                               child: TextFormField(
  //                                 readOnly: true,
  //                                 initialValue:
  //                                 (item.poqty ?? 0).toStringAsFixed(2),
  //
  //                                 style: const TextStyle(
  //                                     fontWeight: FontWeight.bold),
  //
  //                                 textAlign: TextAlign.center,
  //
  //                                 decoration: InputDecoration(
  //                                   contentPadding:
  //                                   const EdgeInsets.fromLTRB(
  //                                       8.0, 0.0, 8.0, 0.0),
  //
  //                                   focusedBorder: OutlineInputBorder(
  //                                     borderSide: BorderSide(
  //                                       color: Theme.of(context).primaryColor,
  //                                     ),
  //                                     borderRadius: const BorderRadius.all(
  //                                         Radius.circular(10)),
  //                                   ),
  //
  //                                   enabledBorder: OutlineInputBorder(
  //                                     borderSide: BorderSide(
  //                                       color: Theme.of(context).primaryColor,
  //                                     ),
  //                                     borderRadius: const BorderRadius.all(
  //                                         Radius.circular(10)),
  //                                   ),
  //                                 ),
  //                               ),
  //                             ),
  //                           ),
  //
  //                           // INW QTY
  //                           const Expanded(
  //                             flex: 2,
  //                             child: Text("Inw Qty"),
  //                           ),
  //
  //                           Expanded(
  //                             flex: 4,
  //                             child: Container(
  //                               margin: const EdgeInsets.only(right: 12),
  //                               height: BaseUtitiles
  //                                   .getheightofPercentage(context, 4),
  //
  //                               child: TextFormField(
  //                                 readOnly: true,
  //
  //                                 initialValue:
  //                                 (item.inwqty ?? 0).toStringAsFixed(2),
  //
  //                                 style: const TextStyle(
  //                                     fontWeight: FontWeight.bold),
  //
  //                                 textAlign: TextAlign.center,
  //
  //                                 decoration: InputDecoration(
  //                                   contentPadding:
  //                                   const EdgeInsets.fromLTRB(
  //                                       8.0, 0.0, 8.0, 0.0),
  //
  //                                   focusedBorder: OutlineInputBorder(
  //                                     borderSide: BorderSide(
  //                                       color: Theme.of(context).primaryColor,
  //                                     ),
  //                                     borderRadius: const BorderRadius.all(
  //                                         Radius.circular(10)),
  //                                   ),
  //
  //                                   enabledBorder: OutlineInputBorder(
  //                                     borderSide: BorderSide(
  //                                       color: Theme.of(context).primaryColor,
  //                                     ),
  //                                     borderRadius: const BorderRadius.all(
  //                                         Radius.circular(10)),
  //                                   ),
  //                                 ),
  //                               ),
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                     Container(
  //                       margin: const EdgeInsets.only(
  //                           top: 10, left: 8, bottom: 10, right: 3),
  //
  //                       child: Row(
  //                         children: [
  //
  //                           // PO QTY
  //                           const Expanded(
  //                             flex: 2,
  //                             child: Text("Qty++"),
  //                           ),
  //
  //                           Expanded(
  //                             flex: 4,
  //                             child: Container(
  //                               margin: const EdgeInsets.only(right: 11),
  //                               height: BaseUtitiles
  //                                   .getheightofPercentage(context, 4),
  //
  //                               child: TextFormField(
  //                                 readOnly: true,
  //                                 initialValue:
  //                                 (item.adDqty ?? 0).toStringAsFixed(2),
  //
  //                                 style: const TextStyle(
  //                                     fontWeight: FontWeight.bold),
  //
  //                                 textAlign: TextAlign.center,
  //
  //                                 decoration: InputDecoration(
  //                                   contentPadding:
  //                                   const EdgeInsets.fromLTRB(
  //                                       8.0, 0.0, 8.0, 0.0),
  //
  //                                   focusedBorder: OutlineInputBorder(
  //                                     borderSide: BorderSide(
  //                                       color: Theme.of(context).primaryColor,
  //                                     ),
  //                                     borderRadius: const BorderRadius.all(
  //                                         Radius.circular(10)),
  //                                   ),
  //
  //                                   enabledBorder: OutlineInputBorder(
  //                                     borderSide: BorderSide(
  //                                       color: Theme.of(context).primaryColor,
  //                                     ),
  //                                     borderRadius: const BorderRadius.all(
  //                                         Radius.circular(10)),
  //                                   ),
  //                                 ),
  //                               ),
  //                             ),
  //                           ),
  //
  //                           // INW QTY
  //                           const Expanded(
  //                             flex: 2,
  //                             child: Text("Qty--"),
  //                           ),
  //
  //                           Expanded(
  //                             flex: 4,
  //                             child: Container(
  //                               margin: const EdgeInsets.only(right: 12),
  //                               height: BaseUtitiles
  //                                   .getheightofPercentage(context, 4),
  //
  //                               child: TextFormField(
  //                                 readOnly: true,
  //
  //                                 initialValue:
  //                                 (item.lesSqty ?? 0).toStringAsFixed(2),
  //
  //                                 style: const TextStyle(
  //                                     fontWeight: FontWeight.bold),
  //
  //                                 textAlign: TextAlign.center,
  //
  //                                 decoration: InputDecoration(
  //                                   contentPadding:
  //                                   const EdgeInsets.fromLTRB(
  //                                       8.0, 0.0, 8.0, 0.0),
  //
  //                                   focusedBorder: OutlineInputBorder(
  //                                     borderSide: BorderSide(
  //                                       color: Theme.of(context).primaryColor,
  //                                     ),
  //                                     borderRadius: const BorderRadius.all(
  //                                         Radius.circular(10)),
  //                                   ),
  //
  //                                   enabledBorder: OutlineInputBorder(
  //                                     borderSide: BorderSide(
  //                                       color: Theme.of(context).primaryColor,
  //                                     ),
  //                                     borderRadius: const BorderRadius.all(
  //                                         Radius.circular(10)),
  //                                   ),
  //                                 ),
  //                               ),
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //               );
  //             },
  //           )),
  //         ),
  //       ],
  //     ),
  //   );
  // }


  void showInwardDetailsDialog(BuildContext context, item) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            width: double.infinity,
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.75,
            ),
            padding: const EdgeInsets.all(14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // HEADER
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: Theme.of(context)
                            .primaryColor
                            .withOpacity(0.10),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        Icons.gamepad_outlined,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),

                    const SizedBox(width: 10),

                    const Expanded(
                      child: Text(
                        "Inward Details",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    IconButton(
                      onPressed: () {
                        Navigator.pop(dialogContext);
                      },
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),

                const Divider(),

                // MATERIAL NAME
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .primaryColor
                        .withOpacity(0.06),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Material",
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.materialName ?? "",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // LIST HEADER
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        "Inward Records",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    // Obx(() => Text(
                    //   "${poQtyAmdController.poQtyAmdInwList.length} Records",
                    //   style: TextStyle(
                    //     fontSize: 11,
                    //     color: Theme.of(context).primaryColor,
                    //     fontWeight: FontWeight.w600,
                    //   ),
                    // )),
                  ],
                ),

                const SizedBox(height: 8),

                // INWARD LIST
                // Flexible(
                //   child: Obx(() {
                //     final list =
                //         poQtyAmdController.poQtyAmdInwList;
                //
                //     if (list.isEmpty) {
                //       return const Center(
                //         child: Padding(
                //           padding: EdgeInsets.all(20),
                //           child: Text("No Inward Details Found"),
                //         ),
                //       );
                //     }
                //
                //     return ListView.builder(
                //       shrinkWrap: true,
                //       itemCount: list.length,
                //       physics: const BouncingScrollPhysics(),
                //
                //       itemBuilder: (context, index) {
                //         final inward = list[index];
                //
                //         return Container(
                //           margin: const EdgeInsets.only(bottom: 10),
                //           padding: const EdgeInsets.all(11),
                //
                //           decoration: BoxDecoration(
                //             color: Colors.white,
                //             borderRadius: BorderRadius.circular(12),
                //             border: Border.all(
                //               color: Colors.grey.shade300,
                //             ),
                //             boxShadow: [
                //               BoxShadow(
                //                 color: Colors.black.withOpacity(0.03),
                //                 blurRadius: 4,
                //                 offset: const Offset(0, 2),
                //               ),
                //             ],
                //           ),
                //
                //           child: Column(
                //             crossAxisAlignment: CrossAxisAlignment.start,
                //             children: [
                //
                //               // ITEM NAME AND SCALE
                //               Text(
                //                 "${inward.materialName ?? ""} (${inward.scaleName.toString().trim() ?? ""})",
                //                 style: TextStyle(
                //                   fontSize: 13,
                //                   fontWeight: FontWeight.bold,
                //                   color: Theme.of(context).primaryColor,
                //                 ),
                //               ),
                //
                //               const SizedBox(height: 10),
                //
                //               // INWARD NO
                //               _inwardInfo(
                //                 "Inward No",
                //                 inward.inwardNo ?? "-",
                //                 Icons.receipt_long_rounded,
                //               ),
                //
                //               const SizedBox(height: 8),
                //
                //               // INWARD DATE
                //               _inwardInfo(
                //                 "Inward Date",
                //                 inward.inwardDate ?? "-",
                //                 Icons.calendar_month_rounded,
                //               ),
                //
                //               const SizedBox(height: 12),
                //
                //               // QTY DETAILS
                //               Row(
                //                 children: [
                //                   Expanded(
                //                     child: _inwardQtyBox(
                //                       "PO Qty",
                //                       (inward.poQty ?? 0)
                //                           .toStringAsFixed(2),
                //                       Colors.blue,
                //                     ),
                //                   ),
                //
                //                   const SizedBox(width: 10),
                //
                //                   Expanded(
                //                     child: _inwardQtyBox(
                //                       "Inward Qty",
                //                       (inward.inwardQty ?? 0)
                //                           .toStringAsFixed(2),
                //                       Colors.green,
                //                     ),
                //                   ),
                //                 ],
                //               ),
                //
                //               const SizedBox(height: 10),
                //
                //               // IMAGE
                //               Obx(() {
                //                 final images =
                //                     poQtyAmdController.inwardImageMap[inward.materialInwardMasId] ?? [];
                //
                //                 return Container(
                //                   width: double.infinity,
                //                   padding: const EdgeInsets.symmetric(
                //                     horizontal: 12,
                //                     vertical: 10,
                //                   ),
                //                   decoration: BoxDecoration(
                //                     color: const Color(0xFFF7F6FF),
                //                     borderRadius: BorderRadius.circular(10),
                //                     border: Border.all(
                //                       color: const Color(0xFFE5E0FF),
                //                     ),
                //                   ),
                //                   child: Row(
                //                     children: [
                //                       Icon(
                //                         Icons.photo_library_outlined,
                //                         size: 20,
                //                         color: Theme.of(context).primaryColor,
                //                       ),
                //                       const SizedBox(width: 8),
                //
                //                       const Expanded(
                //                         child: Text(
                //                           "Inward Images",
                //                           style: TextStyle(
                //                             fontSize: 12,
                //                             fontWeight: FontWeight.w600,
                //                           ),
                //                           overflow: TextOverflow.ellipsis,
                //                         ),
                //                       ),
                //
                //                       if (images.isNotEmpty) ...[
                //                         Text(
                //                           "${images.length} Images",
                //                           style: TextStyle(
                //                             fontSize: 11,
                //                             color: Theme.of(context).primaryColor,
                //                             fontWeight: FontWeight.w600,
                //                           ),
                //                         ),
                //                         const SizedBox(width: 8),
                //
                //                         InkWell(
                //                           borderRadius: BorderRadius.circular(7),
                //                           onTap: () {
                //                             showDialog(
                //                               context: context,
                //                               builder: (context) => SelectTypeDialog(
                //                                 imagePaths: images.toList(),type: "Inward",
                //                               ),
                //                             );
                //                           },
                //                           child: Container(
                //                             padding: const EdgeInsets.symmetric(
                //                               horizontal: 10,
                //                               vertical: 6,
                //                             ),
                //                             decoration: BoxDecoration(
                //                               color: Theme.of(context).primaryColor,
                //                               borderRadius: BorderRadius.circular(7),
                //                             ),
                //                             child: const Row(
                //                               mainAxisSize: MainAxisSize.min,
                //                               children: [
                //                                 Icon(
                //                                   Icons.visibility_outlined,
                //                                   size: 14,
                //                                   color: Colors.white,
                //                                 ),
                //                                 SizedBox(width: 4),
                //                                 Text(
                //                                   "View",
                //                                   style: TextStyle(
                //                                     fontSize: 11,
                //                                     color: Colors.white,
                //                                     fontWeight: FontWeight.w600,
                //                                   ),
                //                                 ),
                //                               ],
                //                             ),
                //                           ),
                //                         ),
                //                       ] else
                //                         const Text(
                //                           "No images found",
                //                           style: TextStyle(
                //                             fontSize: 11,
                //                             color: Colors.grey,
                //                             fontWeight: FontWeight.w500,
                //                           ),
                //                         ),
                //                     ],
                //                   ),
                //                 );
                //               })
                //             ],
                //           ),
                //         );
                //       },
                //     );
                //   }),
                // ),

                const SizedBox(height: 10),

                // CLOSE BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 42,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                      Theme.of(context).primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(dialogContext);
                    },
                    child: const Text(
                      "Close",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }


  Widget _inwardInfo(
      String title,
      String value,
      IconData icon,
      ) {
    return Row(
      children: [
        Icon(
          icon,
          size: 16,
          color: Colors.grey.shade600,
        ),
        const SizedBox(width: 7),
        Text(
          "$title : ",
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade700,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _inwardQtyBox(
      String title,
      String value,
      Color color,
      ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 9,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.07),
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          color: color.withOpacity(0.25),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 11,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      height: 55,
      width: 65,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),
      child: const Icon(
        Icons.image_not_supported_outlined,
        color: Colors.grey,
        size: 24,
      ),
    );
  }


  Future SubmitAlert(BuildContext context) async {
    return await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Alert!'),
        content: Text('Are you sure to ${poRateAmdController.saveButton.value}?'),
        actions:[
          Container(
            margin: const EdgeInsets.only(left: 20,right: 20),
            child: IntrinsicHeight(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: TextButton(onPressed: (){
                      Navigator.pop(context);
                    }, child: const Text("Cancel", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: RequestConstant.Lable_Font_SIZE))),
                  ),
                  VerticalDivider(
                    color: Colors.grey.shade400,  //color of divider
                    width: 5, //width space of divider
                    thickness: 2, //thickness of divier line
                    indent: 15, //Spacing at the top of divider.
                    endIndent: 15, //Spacing at the bottom of divider.
                  ),

                  Expanded(
                    child: StatefulBuilder(
                      builder: (context, setState) => TextButton(
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            if (await BaseUtitiles.checkNetworkAndShowLoader(context)) {
                              await poRateAmdController.getPoRateAmdDet(poRateAmdController.poId.value);
                              // await poRateAmdController.Save_EntryScreen(
                              //     context, poRateAmdController.poId.value);
                            } }
                        },
                        child: Text(
                          poRateAmdController.saveButton.value,
                          style: TextStyle(
                            color:  Theme.of(context).primaryColor,
                            fontWeight: FontWeight.bold,
                            fontSize: RequestConstant.Lable_Font_SIZE,
                          ),
                        ),
                      ),
                    ),
                  ),

                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
