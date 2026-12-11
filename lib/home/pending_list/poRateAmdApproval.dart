import 'package:flutter/services.dart';
import '../../../../utilities/requestconstant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app_theme/app_colors.dart';
import '../../../constants/ui_constant/icons_const.dart';
import '../../controller/poRateAmdController.dart';
import '../../utilities/baseutitiles.dart';
import '../../utilities/common_date_fields.dart';
import '../menu/materials/supplier_bill_approval/supplier_bill_entry.dart';

class PORateAmdEntryScreen extends StatefulWidget {
  final String heading;
  final int poId;
  const PORateAmdEntryScreen({Key? key,required this.heading,required this.poId}) : super(key: key);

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
          poRateAmdController.poId.value=widget.poId;
          poRateAmdController.amdNoController.text=element.purAmdno;
          poRateAmdController.selectedProjectId.value = element.projectid;
          poRateAmdController.projectController.text=element.projectName.toString();
          poRateAmdController.selectedSiteId.value = element.siteid;
          poRateAmdController.siteController.text=element.siteName.toString();
          poRateAmdController.supplierController.text=element.supplierName;
          poRateAmdController.poNoController.text=element.purOrdNo;
          poRateAmdController.poDateController.text = CommonDateUtils.formatApiDates(element.purOrdDate);
          poRateAmdController.amdDateControlelr.text = CommonDateUtils.formatApiDates(element.amdDate);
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
    final double height = MediaQuery.of(context).size.height * 50 / 100;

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
            child: Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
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
                      SizedBox(height: 10,),
                      InkWell(
                        child: Container(
                          margin: EdgeInsets.only(left: 20, right: 20),
                          width:
                          BaseUtitiles.getWidthtofPercentage(context, 32),
                          height:
                          BaseUtitiles.getheightofPercentage(context, 5),
                          decoration: BoxDecoration(
                              borderRadius:
                              BorderRadius.all(Radius.circular(10)),
                              color: Theme.of(context).primaryColor),
                          alignment: Alignment.center,
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Icon(
                                Icons.image_outlined,
                                color: Colors.white,
                                size: 20,
                              ),
                              Text(
                                "View Images",
                                style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: RequestConstant.Lable_Font_SIZE,
                                    color: Colors.white),
                              )
                            ],
                          ),
                        ),
                        onTap: () async {
                          await poRateAmdController
                              .getPORateAmdInwImgList(
                            poRateAmdController
                                .poRateAmdMasList[0].purOrdmasId
                          );
                              
                          showDialog(
                            context: context,
                            builder: (context) => SelectTypeDialog(
                              imagePaths: poRateAmdController.inwardImageMap[poRateAmdController
                                  .poRateAmdMasList[0].purOrdmasId] ?? []
                                  ,type: "Inward",
                            ),
                          );
                        },
                      ),
                      SizedBox(height: height),
                    ],
                  ),
                ),
                SizedBox(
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
                ),
              ],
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
          SizedBox(
            height: BaseUtitiles.getheightofPercentage(context, 4),
          ),
          Container(
            margin: const EdgeInsets.only(
              top: 10,
              left: 4,
              bottom: 10,
              right: 4,
            ),
            height: BaseUtitiles.getheightofPercentage(context, 80),
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: poRateAmdController.readListdata.length,
              itemBuilder: (BuildContext context, int index) {
                poRateAmdController.textControllersInitiate();

                return Card(
                  color: Colors.white,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(left: 5, top: 10),
                          child: Row(
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    Flexible(
                                      child: Text(
                                        poRateAmdController
                                            .readListdata.value[index].itemName,
                                        style: TextStyle(
                                          color: Theme.of(context).primaryColor,
                                          fontSize: RequestConstant.Lable_Font_SIZE,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Flexible(
                                      child: Text(
                                        "( ${poRateAmdController.readListdata.value[index].scaleName.toString().trim()} )",
                                        style: TextStyle(
                                          color: Colors.red,
                                          fontSize: RequestConstant.Lable_Font_SIZE,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: horizontalInput(
                                    label: "Po Rate",
                                    controller: poRateAmdController.poRateListController[index],
                                    readOnly: true,
                                  ),
                                ),
                                Expanded(
                                  child: horizontalInput(
                                    label: "S-GST%",
                                    controller: poRateAmdController.s_GSTListController[index],
                                    readOnly: true,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: horizontalInput(
                                    label: "C-GST%",
                                    controller: poRateAmdController.c_GSTListController[index],
                                    readOnly: true,
                                  ),
                                ),
                                Expanded(
                                  child: horizontalInput(
                                    label: "I-GST%",
                                    controller: poRateAmdController.i_GSTListController[index],
                                    readOnly: true,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: horizontalInput(
                                    label: "Amd Rate",
                                    controller: poRateAmdController.amdRateListController[index],
                                    readOnly: false,
                                  ),
                                ),
                                Expanded(
                                  child: horizontalInput(
                                    label: "Disc%",
                                    controller: poRateAmdController.discPerListController[index],
                                    readOnly: false,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: horizontalInput(
                                    label: "Amd S-GST%",
                                    controller: poRateAmdController.amdS_GSTListController[index],
                                    readOnly: poRateAmdController.isIGSTEntered[index],
                                    onChanged: (value) {
                                      poRateAmdController.isSGSTEntered[index] = value.trim().isNotEmpty;
                                      setState(() {
                                        poRateAmdController.amdC_GSTListController[index].text = value;
                                        poRateAmdController.updateGSTRevised(index);
                                      });
                                    },
                                  ),
                                ),
                                Expanded(
                                  child: horizontalInput(
                                    label: "Amd C-GST%",
                                    controller: poRateAmdController.amdC_GSTListController[index],
                                    readOnly: true,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: horizontalInput(
                                    label: "Amd I-GST%",
                                    controller: poRateAmdController.amdI_GSTListController[index],
                                    readOnly: poRateAmdController.isSGSTEntered[index],
                                    onChanged: (value) {
                                      poRateAmdController.isIGSTEntered[index] = value.trim().isNotEmpty;
                                      setState(() {
                                        poRateAmdController.updateGSTRevised(index);
                                      });
                                    },
                                  ),
                                ),
                                Expanded(
                                  child: gstRevisedCheckbox(index),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget horizontalInput({
    required String label,
    required TextEditingController controller,
    bool readOnly = true,
    ValueChanged<String>? onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(left: 5, right: 5, top: 6),
      child: Row(
        children: [
          Expanded(
            flex: 5,
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 11,
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: SizedBox(
              height: BaseUtitiles.getheightofPercentage(context, 4),
              child: TextField(
                controller: controller,
                readOnly: readOnly,
                onChanged: onChanged,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 5),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Theme.of(context).primaryColor,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Theme.of(context).primaryColor,
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget gstRevisedCheckbox(int index) {
    return Padding(
      padding: const EdgeInsets.only(left: 5, right: 5, top: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              "GST Revised",
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          SizedBox(width: 15,),
          Transform.scale(
            scale: 0.9,
            child: Checkbox(
                value: poRateAmdController.gstCheckList[index],
                activeColor: Theme.of(context).primaryColor,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                visualDensity: VisualDensity.compact,
                onChanged: (value) async {
                  print("XXXXXXXXX...${poRateAmdController.gstCheckList[index]}");
                  print("XXXXXXXXX...${value}");
                  setState(() {
                    poRateAmdController.gstCheckList[index] =
                        value ?? false;
                    poRateAmdController
                        .readListdata[index]
                        .gstCheck = value ?? false;
                  });
                  await poRateAmdController.updateDetTable();
                },
            ),
          ),
        ],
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
                              // await poRateAmdController.getPoRateAmdDet(poRateAmdController.poId.value);
                              // await poRateAmdController.SaveDetTable();
                              await poRateAmdController.getDetTablesDatas();
                              await poRateAmdController.Save_EntryScreen(
                                  context, poRateAmdController.poId.value);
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
