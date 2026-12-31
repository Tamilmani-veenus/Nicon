import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import '../../../app_theme/app_colors.dart';
import '../../../commonpopup/requesttype_alert.dart';
import '../../../constants/ui_constant/icons_const.dart';
import '../../../controller/bottomsheet_Controllers.dart';
import '../../../controller/logincontroller.dart';
import '../../../controller/man_power_controller.dart';
import '../../../controller/mrn_preapproval_controller.dart';
import '../../../controller/mrn_request_indent_controller.dart';
import '../../../controller/pendinglistcontroller.dart';
import '../../../controller/projectcontroller.dart';
import '../../../controller/sitecontroller.dart';
import '../../../utilities/apiconstant.dart';
import '../../../utilities/baseutitiles.dart';
import '../../../utilities/requestconstant.dart';
import 'mrnpreapr_itemlist.dart';

class MrnPreApprovalEntryScreen extends StatefulWidget {
  const MrnPreApprovalEntryScreen({Key? key, required this.heading }) : super(key: key);
  final String heading;
  @override
  State<MrnPreApprovalEntryScreen> createState() => _MrnPreApprovalEntryScreenState();
}


class _MrnPreApprovalEntryScreenState extends State<MrnPreApprovalEntryScreen> {
  ProjectController projectController=Get.put(ProjectController());
  SiteController siteController=Get.put(SiteController());
  LoginController loginController=Get.put(LoginController());
  PendingListController pendingListController=Get.put(PendingListController());
  MrnPreApprovalController mrnPreApprovalController=Get.put(MrnPreApprovalController());
  MRN_Request_Controller mrn_request_controller = Get.put(MRN_Request_Controller());
  BottomsheetControllers bottomsheetControllers = Get.put(BottomsheetControllers());
  ManPowerController manPowerController=Get.put(ManPowerController());

  @override
  void initState() {
    super.initState();
    _initializeData(); // call separate async function
  }

  Future<void> _initializeData() async {
    await mrn_request_controller.CheckmaterialBalQty();

    await mrn_request_controller.getAppTypeList();

    // 🔹 Header Data
    for (var element in mrnPreApprovalController.mrnPreAppDetList) {
      mrnPreApprovalController.mrnpre_RequestNoText.text =
          element.no.toString();
      mrnPreApprovalController.mrnpre_RequestDateText.text =
          element.date.toString();
      mrnPreApprovalController.mrnpre_DueDateText.text =
          element.dueDate.toString();

      projectController.projectname.text = element.projectName.toString();
      projectController.selectedProjectId.value = element.ProjectId!;
      siteController.selectedsiteId.value = element.SiteId!;
      siteController.Sitename.text = element.siteName.toString();

      if(AppClient.isSME) {
        mrn_request_controller.SalesOrderNoController.text =
            element.salesNo.toString();
        mrn_request_controller.selectedsalesOrdNoId.value = element.salesOrdNo;
      }
      mrnPreApprovalController.mrnpre_PreparedbyText.text =
          element.preparedBy.toString();
      mrnPreApprovalController.preparedById = element.preparedByid;

      mrn_request_controller.ReqType.value = element.requestType;

      mrnPreApprovalController.mrnpre_ApprovalDateText.text =
          BaseUtitiles.initiateCurrentDateFormat();

      mrnPreApprovalController.mrnpre_ApprovedbyText.text =
          loginController.EmpName();

      mrnPreApprovalController.mrnpre_VerifiedbyText.text =
          element.VerifiedBy.toString();

      mrnPreApprovalController.mrnpre_ReqremarksText.text =
      element.req_remarks == "" ? "-" : element.req_remarks;

      mrn_request_controller.MrnTypeController.text = element.mrnType.toString()=="0" ?"Direct":"Against Boq";
      mrn_request_controller.MrnType.value = element.mrnType.toString();

      mrnPreApprovalController.mrnpre_ApprovalremarksText.text = "";
    }

    // 🔹 Item List
    int i = 0;
    for (var element in mrnPreApprovalController.MaterialAppr_itemview_GetDbList) {
      mrnPreApprovalController.itemlist_textControllersInitiate();

      mrnPreApprovalController.mrnpre_BalQty_ListController[i].text =
          element.balqty.toString();

      mrnPreApprovalController.mrnpre_ReqQty_ListController[i].text =
          element.reqqty.toString();

      mrnPreApprovalController.mrnpre_ApprQty_ListController[i].text =
          element.appqty.toString();

      // ✅ Default approvalType
      mrnPreApprovalController.mrnpre_Approval_ListController[i].text = "P";

      mrnPreApprovalController
          .mrnpre_TransfrProject_ListController[i].text = "--SELECT--";

      mrnPreApprovalController.mrnpre_projectId[i].text = "0";

      mrnPreApprovalController.mrnpre_Description_ListController[i].text =
          element.desc.toString();

      mrnPreApprovalController.mrnpre_Remarks_ListController[i].text =
          element.remarks.toString();

      i++;
    }

    // 🔥 IMPORTANT (if UI depends on this)
    setState(() {});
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

      child: SafeArea(
        top: false,
        child: Scaffold(
          backgroundColor: Setmybackground,
          body:
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 40),
                Container(
                  margin: EdgeInsets.only(left: 15, right: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween, // Space between title and button
                    children: [
                      Expanded(
                        child: Text(
                          widget.heading, // Display the heading passed to the widget
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text(
                          "Back", // Text on the button
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 18,
                          ),
                        ),
                      ),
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
                      padding:
                      const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                      child: TextFormField(
                        readOnly: true,
                        controller: mrnPreApprovalController.mrnpre_RequestNoText,
                        cursorColor: Colors.black,
                        style: const TextStyle(color: Colors.black),
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.zero,
                          border: InputBorder.none,
                          labelText: "Request No",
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

                Row(
                  children: [
                    Expanded(
                      child: Container(
                        margin: EdgeInsets.only(top: 5, left: 10, right: 10),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            side: BorderSide(color: Colors.white70, width: 1),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 3,
                          child: Padding(
                            padding: const EdgeInsets.only(
                                top: 3, left: 10, bottom: 5),
                            child: TextFormField(
                              readOnly: true,
                              controller: mrnPreApprovalController.mrnpre_RequestDateText,
                              cursorColor: Colors.black,
                              style: TextStyle(color: Colors.black),
                              decoration: InputDecoration(
                                contentPadding: EdgeInsets.zero,
                                border: InputBorder.none,
                                labelText: "Request Date",
                                labelStyle: TextStyle(
                                    color: Colors.grey,
                                    fontSize: RequestConstant.Lable_Font_SIZE),
                                prefixIconConstraints:
                                BoxConstraints(minWidth: 0, minHeight: 0),
                                prefixIcon: Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 8, horizontal: 8),
                                    child: ConstIcons.date),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        margin: EdgeInsets.only(top: 5, left: 10, right: 10),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            side: BorderSide(color: Colors.white70, width: 1),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 3,
                          child: Padding(
                            padding: const EdgeInsets.only(
                                top: 3, left: 10, bottom: 5),
                            child: TextFormField(
                              readOnly: true,
                              controller:mrnPreApprovalController.mrnpre_DueDateText,
                              style: TextStyle(color: Colors.black),
                              decoration: InputDecoration(
                                contentPadding: EdgeInsets.zero,
                                border: InputBorder.none,
                                labelText: "Due Date",
                                labelStyle: TextStyle(
                                    color: Colors.grey,
                                    fontSize: RequestConstant.Lable_Font_SIZE),
                                prefixIconConstraints:
                                BoxConstraints(minWidth: 0, minHeight: 0),
                                prefixIcon: Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 8, horizontal: 8),
                                    child: ConstIcons.date),
                              ),
                              onTap: () async {
                                var Entrydate = await showDatePicker(
                                    context: context,
                                    initialDate: DateTime.now(),
                                    firstDate: DateTime(2000),
                                    lastDate: DateTime(2100),
                                    builder: (context, child) {
                                      return Theme(
                                        data: Theme.of(context).copyWith(
                                          colorScheme: ColorScheme.light(
                                            primary: Theme.of(context)
                                                .primaryColor,
                                            // header background color
                                            onPrimary: Colors.white,
                                            // header text color
                                            onSurface: Colors
                                                .black, // body text color
                                          ),
                                          textButtonTheme:
                                          TextButtonThemeData(
                                            style: TextButton.styleFrom(
                                              primary: Colors
                                                  .black, // button text color
                                            ),
                                          ),
                                        ),
                                        child: child!,
                                      );
                                    });
                                mrnPreApprovalController
                                    .mrnpre_DueDateText.text =
                                    BaseUtitiles.selectDateFormat(Entrydate!);
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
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
                        controller: mrnPreApprovalController.mrnpre_ApprovalDateText,
                        style: TextStyle(color: Colors.black),
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.zero,
                          border: InputBorder.none,
                          labelText:  "Approval Date",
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
                      padding:
                      const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                      child: TextFormField(
                        readOnly: true,
                        controller: siteController.Sitename,
                        cursorColor: Colors.black,
                        style: TextStyle(color: Colors.black),
                        decoration: InputDecoration(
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
                              child:  ConstIcons.siteName
                          ),
                        ),
                        validator: (value) {
                          if (value!.isEmpty || value == "--Select--") {
                            return '\u26A0 Required';
                          }
                          return null;
                        },
                      ),
                    ),
                  ),
                ),

                Obx(() =>
                mrn_request_controller.ReqType.value == "SO"
                    ? Container(
                  margin: EdgeInsets.only(top: 5, left: 10, right: 10),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      side: BorderSide(color: Colors.white70, width: 1),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.only(
                          top: 3, left: 10, bottom: 5),
                      child: TextFormField(
                        readOnly: true,
                        controller:
                        mrn_request_controller.SalesOrderNoController,
                        cursorColor: Colors.black,
                        style: TextStyle(color: Colors.black),
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.zero,
                          border: InputBorder.none,
                          labelText: "Sales Order No",
                          labelStyle: TextStyle(
                            color: Colors.grey,
                            fontSize: RequestConstant.Lable_Font_SIZE,
                          ),
                          prefixIconConstraints:
                          BoxConstraints(minWidth: 0, minHeight: 0),
                          prefixIcon: Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: 8, horizontal: 8),
                            child: ConstIcons.nos,
                          ),
                        ),
                        validator: (value) {
                          if (value!.isEmpty || value == "--Select--") {
                            return '⚠ Required';
                          }
                          return null;
                        },
                      ),
                    ),
                  ),
                )
                    : SizedBox.shrink(),
                ),
                if(AppClient.isIosProjects)...[
                  Container(
                    margin:
                    const EdgeInsets.only(top: 2, left: 10, right: 10),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        side: const BorderSide(
                            color: Colors.white70, width: 1),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 3,
                      child: Padding(
                        padding: const EdgeInsets.only(
                            top: 3, left: 10, bottom: 5),
                        child: TextFormField(
                          autovalidateMode:
                          AutovalidateMode.always,
                          readOnly: true,
                          controller: mrn_request_controller
                              .MrnTypeController,
                          cursorColor: Colors.black,
                          style: const TextStyle(color: Colors.black),
                          decoration: const InputDecoration(
                            contentPadding: EdgeInsets.zero,
                            border: InputBorder.none,
                            labelText: "Mrn Type",
                            labelStyle: TextStyle(
                              color: Colors.grey,
                              fontSize: RequestConstant.Lable_Font_SIZE,
                            ),
                            prefixIconConstraints:
                            BoxConstraints(minWidth: 0, minHeight: 0),
                            prefixIcon: Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 8),
                              child: ConstIcons.types,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],

                Container(
                  margin: EdgeInsets.only(top: 5, left: 10, right: 10),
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
                        controller: mrnPreApprovalController.mrnpre_ReqremarksText,
                        cursorColor: Colors.black,
                        style: TextStyle(color: Colors.black),
                        decoration: const InputDecoration(
                          contentPadding: EdgeInsets.zero,
                          border: InputBorder.none,
                          labelText: "Request Remarks",
                          labelStyle: TextStyle(
                              color: Colors.grey,
                              fontSize: RequestConstant.Lable_Font_SIZE),
                          prefixIconConstraints:
                          BoxConstraints(minWidth: 0, minHeight: 0),
                          prefixIcon: Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 8),
                              child: ConstIcons.preparedBy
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
                    child: Padding(padding:
                    const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                      child: TextFormField(
                        autovalidateMode: AutovalidateMode.always,
                        readOnly: false,
                        controller: mrnPreApprovalController.mrnpre_ApprovalremarksText,
                        cursorColor: Colors.black,
                        style: TextStyle(color: Colors.black),
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.zero,
                          border: InputBorder.none,
                          labelText: "Pre Approval Remarks",
                          labelStyle: TextStyle(
                              color: Colors.grey,
                              fontSize: RequestConstant.Lable_Font_SIZE),
                          prefixIconConstraints:
                          BoxConstraints(minWidth: 0, minHeight: 0),
                          prefixIcon: Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 8),
                              child: ConstIcons.preparedBy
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
                      padding:
                      const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                      child: TextFormField(
                        readOnly: true,
                        controller: mrnPreApprovalController.mrnpre_ApprovedbyText,
                        cursorColor: Colors.black,
                        style: TextStyle(color: Colors.black),
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.zero,
                          border: InputBorder.none,
                          labelText:"Pre Approved By",
                          labelStyle: TextStyle(
                              color: Colors.grey,
                              fontSize: RequestConstant.Lable_Font_SIZE),
                          prefixIconConstraints:
                          BoxConstraints(minWidth: 0, minHeight: 0),
                          prefixIcon: Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 8),
                              child: ConstIcons.preparedBy
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                if (mrn_request_controller.checkApprovalLevelData.any(
                      (element) =>
                  element["screenName"] == "MRN" &&
                      element["isVerification"] == true,
                ))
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
                        controller: mrnPreApprovalController.mrnpre_VerifiedbyText,
                        cursorColor: Colors.black,
                        style: TextStyle(color: Colors.black),
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.zero,
                          border: InputBorder.none,
                          labelText: "Verified By",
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
                        controller: mrnPreApprovalController.mrnpre_PreparedbyText,
                        cursorColor: Colors.black,
                        style: TextStyle(color: Colors.black),
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.zero,
                          border: InputBorder.none,
                          labelText: "Prepared By",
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


                SizedBox(height: 5),
                Obx(() {
                  final showLevel3 = mrn_request_controller.MrnType.value == "1";

                  return Container(
                    height: BaseUtitiles.getheightofPercentage(context, 4),
                    margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final availableWidth = constraints.maxWidth - 20;
                        final buttonWidth = showLevel3
                            ? (availableWidth - 14) / 2
                            : availableWidth;

                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [

                            // Level 3 BOQ Button
                            if (showLevel3)
                              SizedBox(
                                width: buttonWidth,
                                height: BaseUtitiles.getheightofPercentage(context, 4),
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Setmybackground,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  onPressed: () async {
                                    await manPowerController.getLevel3ItemList(
                                      context,
                                      type: "MRN",
                                    );
                                  },
                                  child: Obx(() {
                                    return Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.add,
                                          color: Theme.of(context).primaryColor,
                                        ),
                                        const SizedBox(width: 4),
                                        Flexible(
                                          child: Text(
                                            manPowerController.selectedIds.isEmpty
                                                ? "Level 3 BOQ"
                                                : "Level 3 BOQ (${manPowerController.selectedIds.length})",
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              color: Theme.of(context).primaryColor,
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  }),
                                ),
                              ),

                            if (showLevel3)
                              const SizedBox(width: 20),

                            // Next Button
                            SizedBox(
                              width: buttonWidth,
                              height: BaseUtitiles.getheightofPercentage(context, 4),
                              child: InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (BuildContext context) =>
                                          MrnPreapprovalItemlist(),
                                    ),
                                  );
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Theme.of(context).primaryColor,
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    "Next",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: RequestConstant.Lable_Font_SIZE,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  );
                }),
                Obx(() => (mrn_request_controller.MrnType.value == "1" && manPowerController.selectedIds.isNotEmpty)
                    ? const Text(
                  "   ⓘ Note: Tap again to view selected",
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF2E7D32),
                    fontWeight: FontWeight.w500,
                  ),
                )
                    : const SizedBox()),
                SizedBox(height: 20)

              ],
            ),
          ),
        ),
      ),
    );
  }

}
