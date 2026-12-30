import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:nicon/controller/repairBillGeneration_controller.dart';
import '../../../../app_theme/app_colors.dart';
import '../../../../constants/ui_constant/icons_const.dart';
import '../../../../controller/auto_yrwise_no_controller.dart';
import '../../../../controller/bottomsheet_Controllers.dart';
import '../../../../controller/logincontroller.dart';
import '../../../../controller/projectcontroller.dart';
import '../../../../controller/sitecontroller.dart';
import '../../../../utilities/baseutitiles.dart';
import '../../../../utilities/common_date_fields.dart';
import '../../../../utilities/requestconstant.dart';

class RepairBillGenerationEntryScreen extends StatefulWidget {
  final String heading;
  const RepairBillGenerationEntryScreen({super.key,required this.heading});

  @override
  State<RepairBillGenerationEntryScreen> createState() => _RepairBillGenerationEntryScreenState();
}

class _RepairBillGenerationEntryScreenState extends State<RepairBillGenerationEntryScreen> {

  ProjectController projectController = Get.put(ProjectController());
  SiteController siteController = Get.put(SiteController());
  AutoYearWiseNoController autoYearWiseNoController = Get.put(AutoYearWiseNoController());
  BottomsheetControllers bottomsheetControllers = Get.put(BottomsheetControllers());
  RepairBillGenerationController repairBillGenerationController = Get.put(RepairBillGenerationController());
  LoginController loginController = Get.put(LoginController());

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();


  @override
  void initState() {
    var duration = Duration(seconds: 0);
    Future.delayed(duration, () async {
      if (repairBillGenerationController.saveButton.value == RequestConstant.RESUBMIT || repairBillGenerationController.saveButton.value == RequestConstant.VERIFY || repairBillGenerationController.saveButton.value == RequestConstant.APPROVAL) {
        // repairBillGenerationController.bill_editListApiDatas.forEach((element) {
        //   repairBillGenerationController.workid = element.id!;
        //   repairBillGenerationController.autoYearWiseNoController.text =
        //       element.workNo.toString();
        //   repairBillGenerationController.billentryDateController.text =
        //       element.workDate.toString();
        //   projectController.projectname.text = element.projectName.toString();
        //   projectController.selectedProjectId.value = element.projectId;
        //   siteController.Sitename.text = element.siteName.toString();
        //   siteController.selectedsiteId.value = element.siteId;
        //   subcontractorController.Subcontractorname.text =
        //       element.subContName.toString();
        //   subcontractorController.selectedSubcontId.value = element.subContId;
        //   repairBillGenerationController.DirectBillTypeText.text = element.billTypeDesc;
        //   repairBillGenerationController.directBillTypeID.value = element.billType;
        //   subcontractorController.InvoiceNo.text = element.billNo.toString();
        //   repairBillGenerationController.billInvoiceDateController.text =
        //       element.workDate.toString();
        //   repairBillGenerationController.billPaymentWkDateController.text = element.paymentDate;
        //   subcontractorController.selectedWorkOrderId.value =element.workOrderId;
        //   subcontractorController.WorkOrderNo.text = element.workOrderNo ?? "--SELECT--";
        //   repairBillGenerationController.FromdateController.text =
        //       element.fromWorkDate.toString();
        //   repairBillGenerationController.TodateController.text =
        //       element.toWorkDate.toString();
        //   repairBillGenerationController.RemarksController.text =
        //       element.remarks.toString();
        //   repairBillGenerationController.createdById.value=element.createdBy;
        //   reportsController.companyName.text = element.companyName;
        //   reportsController.selectedCompanyId.value = element.companyId;
        // });
      }
      // await repairBillGenerationController.DirectBill_CalculationList();
      if (repairBillGenerationController.saveButton.value == RequestConstant.SUBMIT) {
        await autoYearWiseNoController.AutoYearWiseNo("DIRECT BILL");
        repairBillGenerationController.autoYearWiseNoController.text =
            autoYearWiseNoController.DirectBillautoYrsWise.value;
        repairBillGenerationController.repairbillentryDateController.text = BaseUtitiles.initiateCurrentDateFormat();
        repairBillGenerationController.workid = 0;
        // subcontractorController.selectedWorkOrderId.value = 0;
        projectController.projectname.text = "--SELECT--";
        projectController.selectedProjectId.value = 0;
        siteController.Sitename.text = "--SELECT--";
        siteController.selectedsiteId.value = 0;
        // subcontractorController.Subcontractorname.text = "--SELECT--";
        // subcontractorController.selectedSubcontId.value=0;
        // repairBillGenerationController.DirectBillTypeText.text = "--SELECT--";
        // repairBillGenerationController.directBillTypeID.value = "0";

        // subcontractorController.WorkOrderNo.text = "--SELECT--";
        // repairBillGenerationController.billInvoiceDateController.text = BaseUtitiles.initiateCurrentDateFormat();
        // subcontractorController.InvoiceNo.text="";
        repairBillGenerationController.billPaymentWkDateController.text = BaseUtitiles.initiateCurrentDateFormat();
        repairBillGenerationController.RemarksController.text = "";
        // repairBillGenerationController.to_be_dection_advance = "0";
        repairBillGenerationController.saveButton.value = RequestConstant.SUBMIT;
        // repairBillGenerationController.billgen_itemlistTable_Delete();
        // repairBillGenerationController.ItemGetTableListdata.value.clear();
        //
        // repairBillGenerationController.Advded.text = "0.0";
        // repairBillGenerationController.netBillAmt.text = "0.0";
        // repairBillGenerationController.finalBillAmt.text = "0.0";
        //
        // repairBillGenerationController.billamount.text = "0.0";
        // repairBillGenerationController.Creditamt.text = "0.0";
        // repairBillGenerationController.Debitamt.text = "0.0";
        // repairBillGenerationController.materialDebitamt.text = "0.0";
        // repairBillGenerationController.materialDebitRemarks.text = "-";
        // repairBillGenerationController.CreditRemarksController.text = "-";
        // repairBillGenerationController.DebitRemarksController.text = "-";
        // repairBillGenerationController.Advded.text = repairBillGenerationController.tobededadv.text;
        // repairBillGenerationController.Roundoff.text = "0.0";
        // repairBillGenerationController.netpayamt.text = "0.0";
        // repairBillGenerationController.tobededadv.text = repairBillGenerationControllerd.to_be_dection_advance;
        // repairBillGenerationController.createdById.value=0;
      }
      if (!mounted) return;

      setState(() {});
    });
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus &&
            currentFocus.focusedChild != null) {
          FocusManager.instance.primaryFocus?.unfocus();
        }
      },
      child: Form(
        key: _formKey,
        child: SafeArea(
          top: false,
          child: Scaffold(
            backgroundColor: Setmybackground,
            body: SingleChildScrollView(
              child: Column(
                children: <Widget>[
                  SizedBox(height: 40),
                  Container(
                    margin: EdgeInsets.only(left: 15, right: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            widget.heading,
                            style: TextStyle(
                                fontSize: RequestConstant.Heading_Font_SIZE,
                                fontWeight: FontWeight.bold),
                          ),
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
                          controller: repairBillGenerationController.autoYearWiseNoController,
                          cursorColor: Colors.black,
                          style: TextStyle(color: Colors.black),
                          decoration: InputDecoration(
                              contentPadding: EdgeInsets.zero,
                              border: InputBorder.none,
                              labelText: "Entry No",
                              labelStyle: TextStyle(
                                  color: Colors.grey,
                                  fontSize: RequestConstant.Lable_Font_SIZE),
                              prefixIconConstraints:
                              BoxConstraints(minWidth: 0, minHeight: 0),
                              prefixIcon: Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 8, horizontal: 8),
                                  child: ConstIcons.requestNo)),
                        ),
                      ),
                    ),
                  ),

                  CommonDateFields(
                    date1: CommonDateFieldConfig(
                      title: "Date",
                      value: repairBillGenerationController.repairbillentryDateController.text,
                      controller: repairBillGenerationController.repairbillentryDateController,
                      selectable: loginController.user.value.userType != "S",
                      initialDate: DateTime.tryParse(
                        repairBillGenerationController.repairbillentryDateController.text,
                      ) ??
                          DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime.now(),
                      onChanged: (date) {
                        setState(() {
                          repairBillGenerationController.repairbillentryDateController.text =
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
                          controller: projectController.projectname,
                          cursorColor: Colors.black,
                          style: TextStyle(color: Colors.black),
                          decoration: InputDecoration(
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
                                child: ConstIcons.projectName),
                          ),
                          onTap: () async {
                            if(repairBillGenerationController.saveButton.value == RequestConstant.RESUBMIT
                                || repairBillGenerationController.saveButton.value == RequestConstant.VERIFY
                                || repairBillGenerationController.saveButton.value == RequestConstant.APPROVAL)
                            {}
                            else{
                              await projectController.getProjectList();
                              if(mounted) {
                                bottomsheetControllers.ProjectName(context,
                                    projectController.getdropDownvalue.value);
                              }}
                          },
                          validator: (value) {
                            if (value!.isEmpty || value == "--Select--" || value == "--SELECT--") {
                              return '\u26A0 ${RequestConstant.VALIDATE}';
                            }
                            return null;
                          },
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 10, left: 10, right: 10),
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
                          controller: siteController.Sitename,
                          cursorColor: Colors.black,
                          style: TextStyle(color: Colors.black),
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.zero,
                            border: InputBorder.none,
                            labelText: RequestConstant.SITE_NAME,
                            labelStyle: TextStyle(
                                color: Colors.grey,
                                fontSize: RequestConstant.Lable_Font_SIZE),
                            prefixIconConstraints:
                            BoxConstraints(minWidth: 0, minHeight: 0),
                            prefixIcon: Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 8),
                                child: ConstIcons.siteName),
                          ),
                          onTap: () {
                            if(repairBillGenerationController.saveButton.value == RequestConstant.RESUBMIT
                                || repairBillGenerationController.saveButton.value == RequestConstant.VERIFY
                                || repairBillGenerationController.saveButton.value == RequestConstant.APPROVAL)
                            {}
                            else{
                              setState(() {
                                bottomsheetControllers.SiteName(context,
                                    siteController.getSiteDropdownvalue.value);
                              });}
                          },
                          validator: (value) {
                            if (value!.isEmpty || value == "--Select--" || value == "--SELECT--") {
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
                          // controller: subcontractorController.Subcontractorname,
                          cursorColor: Colors.black,
                          style: TextStyle(color: Colors.black),
                          decoration: InputDecoration(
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
                                child: ConstIcons.supplierName),
                          ),
                          onTap: () async {
                            if(repairBillGenerationController.saveButton.value == RequestConstant.RESUBMIT
                                || repairBillGenerationController.saveButton.value == RequestConstant.VERIFY
                                || repairBillGenerationController.saveButton.value == RequestConstant.APPROVAL)
                            {}
                            else{
                              // await subcontractorController.getSubcontList(context, projectController.selectedProjectId.value, siteController.selectedsiteId.value,"billdirect");
                              // bottomsheetControllers.SubcontractorName(context, subcontractorController.getdropDownvalue.value);
                            }
                          },
                          validator: (value) {
                            if (value!.isEmpty || value == "--Select--" || value == "--SELECT--") {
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
                          // controller: subcontractorController.WorkOrderNo,
                          cursorColor: Colors.black,
                          style: TextStyle(color: Colors.black),
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.zero,
                            border: InputBorder.none,
                            labelText: 'Work Order No',
                            labelStyle: TextStyle(
                                color: Colors.grey,
                                fontSize: RequestConstant.Lable_Font_SIZE),
                            prefixIconConstraints:
                            BoxConstraints(minWidth: 0, minHeight: 0),
                            prefixIcon: Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 8),
                                child: ConstIcons.dcNo),
                          ),
                          onTap: ()  async {
                            if(repairBillGenerationController.saveButton.value == RequestConstant.RESUBMIT
                                || repairBillGenerationController.saveButton.value == RequestConstant.VERIFY
                                || repairBillGenerationController.saveButton.value == RequestConstant.APPROVAL)
                            {}
                            else{
                            //   await subcontractorController.getWorkOrderNoList("BILL DIRECT",
                            //       projectController.selectedProjectId.value,
                            //       siteController.selectedsiteId.value,
                            //       subcontractorController.selectedSubcontId.value);
                            //   bottomsheetControllers.WorkOrderName(context,
                            //       subcontractorController.getdpDnWrkOrderValue.value,type: "BILL DIRECT");
                            }
                            },
                        ),
                      ),
                    ),
                  ),

                  CommonDateFields(
                    date1: CommonDateFieldConfig(
                      title: "Payment Date",
                      lastDate: DateTime.now(),
                      value: repairBillGenerationController.billPaymentWkDateController.text,
                      controller: repairBillGenerationController.billPaymentWkDateController,
                      selectable: repairBillGenerationController.saveButton.value != RequestConstant.RESUBMIT,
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
                          controller: repairBillGenerationController.RemarksController,
                          cursorColor: Colors.black,
                          style: const TextStyle(color: Colors.black),
                          decoration: const InputDecoration(
                            contentPadding: EdgeInsets.zero,
                            border: InputBorder.none,
                            labelText: RequestConstant.REMARKS,
                            labelStyle: TextStyle(
                                color: Colors.grey,
                                fontSize: RequestConstant.Lable_Font_SIZE),
                            prefixIconConstraints: BoxConstraints(minWidth: 0, minHeight: 0),
                            prefixIcon: Padding(padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8), child: ConstIcons.remarks),
                          ),
                          // validator: (value) {
                          //   if (value!.isEmpty) {
                          //     return '\u26A0 ${RequestConstant.VALIDATE}';
                          //   }
                          //   return null;
                          // },
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: BaseUtitiles.getheightofPercentage(context, 1)),
                ],
              ),
            ),
            bottomNavigationBar: Container(
              height: BaseUtitiles.getheightofPercentage(context, 4),
              margin: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  InkWell(
                    child: Container(
                      margin: EdgeInsets.only(left: 20, right: 20),
                      width: BaseUtitiles.getWidthtofPercentage(context, 25),
                      height: BaseUtitiles.getheightofPercentage(context, 4),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          color: Theme.of(context).primaryColor

                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "NEXT",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: RequestConstant.Lable_Font_SIZE,
                            color: Colors.white
                        ),
                      ),
                    ),
                    onTap: () {
                      if(_formKey.currentState!.validate()){
                        _formKey.currentState!.save();
                        // repairBillGenerationController.tobededadv.addListener(() {
                        //   repairBillGenerationController.updateAdvanceReadOnly();
                        // });
                        // Navigator.push(
                        //     context,
                        //     MaterialPageRoute(
                        //         builder: (context) => Bill_Generation_Itemlist()));
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
