import 'package:flutter/services.dart';
import '../../../../utilities/requestconstant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app_theme/app_colors.dart';
import '../../../constants/ui_constant/icons_const.dart';
import '../../controller/poQtyAmdController.dart';
import '../../utilities/baseutitiles.dart';

class POQtyAmdEntryScreen extends StatefulWidget {
  final String heading;
  final String againstType;
  const POQtyAmdEntryScreen({Key? key,required this.heading,required this.againstType}) : super(key: key);

  @override
  State<POQtyAmdEntryScreen> createState() => _POQtyAmdEntryScreenState();
}

class _POQtyAmdEntryScreenState extends State<POQtyAmdEntryScreen> {
  PoQtyAmdController poQtyAmdController = Get.put(PoQtyAmdController());

  @override
  void initState() {
    var duration = const Duration(seconds: 0);
    Future.delayed(duration, () async {
      poQtyAmdController.poId.value=0;
      if(poQtyAmdController.saveButton.value == RequestConstant.SUBMIT){
        poQtyAmdController.poQtyAmdMasList.forEach((element) {
          poQtyAmdController.poId.value=element.amdId;
          poQtyAmdController.amdNoController.text=element.purOrdAmdNo;
          poQtyAmdController.projectController.text=element.projectName.toString();
          poQtyAmdController.siteController.text=element.siteName.toString();
          poQtyAmdController.supplierController.text=element.supplierName;
          poQtyAmdController.poNoController.text=element.purchaseOrdNo;
          poQtyAmdController.poDateController.text = element.poDate;
          poQtyAmdController.amdDateControlelr.text = element.purOrdAmdDate;
          poQtyAmdController.amdTypeController.text = element.appStatus;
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
                      child: Text(poQtyAmdController.saveButton.value,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: RequestConstant.Lable_Font_SIZE,
                            color: Colors.white),
                      ),
                    ),
                    // onTap: () {
                    //   if (_formKey.currentState!.validate()) {
                    //     if (fromsiteController.selectedsiteId.value == 0) {
                    //       BaseUtitiles.showToast("Please select SiteName");
                    //     }
                    //     else {
                    //       bool hasInvalid = false;
                    //       for (int i = 0; i <
                    //           transferAcknowController.readListdata.length; i++) {
                    //         final controller = transferAcknowController
                    //             .ackQtyListController[i];
                    //         final text = controller.text.trim();
                    //
                    //         if (text.isEmpty) {
                    //           hasInvalid = true;
                    //           break;
                    //         }
                    //
                    //         final value = double.tryParse(text);
                    //         if (value == null || value <= 0) {
                    //           hasInvalid = true;
                    //           break;
                    //         }
                    //       }
                    //       if (hasInvalid) {
                    //         BaseUtitiles.showToast(
                    //             "Ack Qty Should Not be Zero or Empty");
                    //       } else {
                    //         SubmitAlert(context);
                    //       }
                    //     }
                    //   }
                    // }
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
                              controller: poQtyAmdController.amdNoController,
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
                              controller: poQtyAmdController.projectController,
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
                              controller: poQtyAmdController.siteController,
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
                              controller: poQtyAmdController.supplierController,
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
                              controller: poQtyAmdController.poNoController,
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
                              controller: poQtyAmdController.poDateController,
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
                              controller: poQtyAmdController.amdDateControlelr,
                              cursorColor: Colors.black,
                              style: TextStyle(color: Colors.black),
                              decoration: const InputDecoration(
                                contentPadding: EdgeInsets.zero,
                                border: InputBorder.none,
                                labelText: "Amendment Date",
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
                              controller: poQtyAmdController.amdTypeController,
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
                    ],
                  ),
                  Obx(() => Visibility(
                      visible: poQtyAmdController.poQtyAmdDetList.value.isEmpty ? false : true,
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
                                            child: ListDetails(context, scrollController)),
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

                      ))),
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
          SizedBox(
            height: BaseUtitiles.getheightofPercentage(context, 4),
          ),

          Container(
            margin: const EdgeInsets.only(
                top: 10, left: 4, bottom: 10, right: 4),
            height: BaseUtitiles.getheightofPercentage(context, 80),

            child: Obx(() => ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.zero,

              itemCount: poQtyAmdController
                  .poQtyAmdDetList.length,

              itemBuilder: (BuildContext context, int index) {

                final item = poQtyAmdController
                    .poQtyAmdDetList[index];

                return Card(
                  color: Colors.white,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [

                      // MATERIAL NAME + SCALE
                      Container(
                        margin: const EdgeInsets.only(left: 5, top: 10, right: 5),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                "${item.materialName ?? ""} (${item.scaleName ?? ""})",
                                textAlign: TextAlign.left,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: RequestConstant.Dropdown_Font_SIZE,
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                            ),
                            if(widget.againstType == "DIRECT")
                            IconButton(
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                              onPressed: () {
                                // Search button action
                              },
                              icon: Icon(
                                Icons.search_rounded,
                                color: Theme.of(context).primaryColor,
                                size: 23,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // PO QTY AND INW QTY
                      Container(
                        margin: const EdgeInsets.only(
                            top: 10, left: 8, bottom: 10, right: 3),

                        child: Row(
                          children: [

                            // PO QTY
                            const Expanded(
                              flex: 3,
                              child: Text("PO Qty"),
                            ),

                            Expanded(
                              flex: 4,
                              child: Container(
                                margin: const EdgeInsets.only(right: 11),
                                height: BaseUtitiles
                                    .getheightofPercentage(context, 4),

                                child: TextFormField(
                                  readOnly: true,
                                  initialValue:
                                  (item.poqty ?? 0).toStringAsFixed(2),

                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),

                                  textAlign: TextAlign.center,

                                  decoration: InputDecoration(
                                    contentPadding:
                                    const EdgeInsets.fromLTRB(
                                        8.0, 0.0, 8.0, 0.0),

                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Theme.of(context).primaryColor,
                                      ),
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(10)),
                                    ),

                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Theme.of(context).primaryColor,
                                      ),
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(10)),
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            // INW QTY
                            const Expanded(
                              flex: 2,
                              child: Text("Inw Qty"),
                            ),

                            Expanded(
                              flex: 4,
                              child: Container(
                                margin: const EdgeInsets.only(left: 8),
                                height: BaseUtitiles
                                    .getheightofPercentage(context, 4),

                                child: TextFormField(
                                  readOnly: true,

                                  initialValue:
                                  (item.inwqty ?? 0).toStringAsFixed(2),

                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),

                                  textAlign: TextAlign.center,

                                  decoration: InputDecoration(
                                    contentPadding:
                                    const EdgeInsets.fromLTRB(
                                        8.0, 0.0, 8.0, 0.0),

                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Theme.of(context).primaryColor,
                                      ),
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(10)),
                                    ),

                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Theme.of(context).primaryColor,
                                      ),
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(10)),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(
                            top: 10, left: 8, bottom: 10, right: 3),

                        child: Row(
                          children: [

                            // PO QTY
                            const Expanded(
                              flex: 3,
                              child: Text("Qty++"),
                            ),

                            Expanded(
                              flex: 4,
                              child: Container(
                                margin: const EdgeInsets.only(right: 11),
                                height: BaseUtitiles
                                    .getheightofPercentage(context, 4),

                                child: TextFormField(
                                  readOnly: true,
                                  initialValue:
                                  (item.adDqty ?? 0).toStringAsFixed(2),

                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),

                                  textAlign: TextAlign.center,

                                  decoration: InputDecoration(
                                    contentPadding:
                                    const EdgeInsets.fromLTRB(
                                        8.0, 0.0, 8.0, 0.0),

                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Theme.of(context).primaryColor,
                                      ),
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(10)),
                                    ),

                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Theme.of(context).primaryColor,
                                      ),
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(10)),
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            // INW QTY
                            const Expanded(
                              flex: 2,
                              child: Text("Qty--"),
                            ),

                            Expanded(
                              flex: 4,
                              child: Container(
                                margin: const EdgeInsets.only(left: 8),
                                height: BaseUtitiles
                                    .getheightofPercentage(context, 4),

                                child: TextFormField(
                                  readOnly: true,

                                  initialValue:
                                  (item.lesSqty ?? 0).toStringAsFixed(2),

                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),

                                  textAlign: TextAlign.center,

                                  decoration: InputDecoration(
                                    contentPadding:
                                    const EdgeInsets.fromLTRB(
                                        8.0, 0.0, 8.0, 0.0),

                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Theme.of(context).primaryColor,
                                      ),
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(10)),
                                    ),

                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Theme.of(context).primaryColor,
                                      ),
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(10)),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            )),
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
        // content: Text('Are you sure to ${transferAcknowController.saveButton.value}?'),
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

                  // Expanded(
                  //   child: StatefulBuilder(
                  //     builder: (context, setState) => TextButton(
                  //       onPressed: () async {
                  //         if (_formKey.currentState!.validate()) {
                  //           if (await BaseUtitiles.checkNetworkAndShowLoader(context)) {
                  //             await transferAcknowController.getDetTablesDatas();
                  //             await transferAcknowController.Save_EntryScreen(
                  //                 context, transferAcknowController.transferId.value);
                  //           } }
                  //       },
                        // child: Text(
                        //   transferAcknowController.saveButton.value,
                        //   style: TextStyle(
                        //     color:  Theme.of(context).primaryColor,
                        //     fontWeight: FontWeight.bold,
                        //     fontSize: RequestConstant.Lable_Font_SIZE,
                        //   ),
                    //     ),
                    //   ),
                    // ),
                  // ),

                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
