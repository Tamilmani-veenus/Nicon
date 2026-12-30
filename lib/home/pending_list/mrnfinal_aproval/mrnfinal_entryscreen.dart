import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../controller/bottomsheet_Controllers.dart';
import '../../../app_theme/app_colors.dart';
import '../../../constants/ui_constant/icons_const.dart';
import '../../../controller/logincontroller.dart';
import '../../../controller/man_power_controller.dart';
import '../../../controller/mrn_finalapproval_controller.dart';
import '../../../controller/mrn_preapproval_controller.dart';
import '../../../controller/mrn_request_indent_controller.dart';
import '../../../controller/pendinglistcontroller.dart';
import '../../../controller/projectcontroller.dart';
import '../../../controller/sitecontroller.dart';
import '../../../utilities/apiconstant.dart';
import '../../../utilities/baseutitiles.dart';
import '../../../utilities/common_date_fields.dart';
import '../../../utilities/requestconstant.dart';
import 'mrnfinal_itemlist.dart';

class MrnfinalEntryScreen extends StatefulWidget {
  final String heading;
  const MrnfinalEntryScreen({Key? key,required this.heading}) : super(key: key);

  @override
  State<MrnfinalEntryScreen> createState() => _MrnfinalEntryScreenState();
}

class _MrnfinalEntryScreenState extends State<MrnfinalEntryScreen> {

  MrnFinalApprovalController mrnFinalApprovalController = Get.put(MrnFinalApprovalController());
  MrnPreApprovalController mrnPreApprovalController = Get.put(MrnPreApprovalController());
  ProjectController projectController = Get.put(ProjectController());
  SiteController siteController = Get.put(SiteController());
  PendingListController pendingListController = Get.put(PendingListController());
  LoginController loginController = Get.put(LoginController());
  BottomsheetControllers bottomsheetControllers = Get.put(BottomsheetControllers());
  MRN_Request_Controller mrn_request_controller = Get.put(MRN_Request_Controller());
  ManPowerController manPowerController=Get.put(ManPowerController());

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  Future<void> _initializeData() async {
    await mrn_request_controller.CheckmaterialBalQty();
    await mrn_request_controller.getAppTypeList();
    mrnFinalApprovalController.mrnfinalAppDetList.forEach((element) {
      mrnFinalApprovalController.RequestNoText.text = element.no.toString();
      mrnFinalApprovalController.RequestDateText.text =
          element.date.toString();
      mrnFinalApprovalController.DueDateText.text =
          element.dueDate.toString();
      projectController.projectname.text = element.projectName.toString();
      projectController.selectedProjectId.value = element.ProjectId!;
      siteController.selectedsiteId.value = element.SiteId!;
      siteController.Sitename.text = element.siteName.toString();
      mrn_request_controller.ReqType.value = element.requestType;
      if(AppClient.isSME) {
        mrn_request_controller.SalesOrderNoController.text =
            element.salesOrderNo.toString();
        mrn_request_controller.selectedsalesOrdNoId.value = element.salesOrdNo;
      }
      mrnFinalApprovalController.PreparedbyText.text =
          element.preparedBy.toString();
      mrnFinalApprovalController.preparedById = element.preparedByid;
      mrnFinalApprovalController.ApprovalDateText.text =
          BaseUtitiles.initiateCurrentDateFormat();
      mrnFinalApprovalController.ApprovedbyText.text =
          element.PreapprovedBy.toString();
      mrnFinalApprovalController.VerifiedbyText.text =
          element.VerifiedBy.toString();
      mrnFinalApprovalController.ReqremarksText.text =
          element.req_remarks.toString();
      mrnFinalApprovalController.ApprovalremarksText.text =
      element.app_remarks.toString()=="null" ?"-":element.app_remarks.toString();
      mrn_request_controller.MrnTypeController.text = element.mrnType.toString()=="0" ?"Direct":"Against Boq";
      mrn_request_controller.MrnType.value = element.mrnType.toString();
    });
    if(AppClient.isAnusamm && mrn_request_controller.ReqType.value == "PO") {
      mrn_request_controller.CheckBalQtyProAndSite();
    }
    int i = 0;
    mrnFinalApprovalController.MaterialFinalAppr_itemview_GetDbList.forEach((
        element) {
      mrnFinalApprovalController.itemlist_textControllersInitiate();
      mrnFinalApprovalController.BalQty_ListController[i].text =
          element.balqty.toString();
      mrnFinalApprovalController.ReqQty_ListController[i].text =
          element.reqqty.toString();
      mrnFinalApprovalController.ApprQty_ListController[i].text =
          element.appqty.toString();
      mrnFinalApprovalController.Approval_ListController[i].text =
          element.apptype;
      mrnFinalApprovalController.TransfrProject_ListController[i].text =
      element.tranfromprjname.toString() == "null" ? "--SELECT--" : element
          .tranfromprjname.toString();
      mrnFinalApprovalController.projectId[i].text =
          element.tranfromprjid.toString();
      mrnFinalApprovalController.Description_ListController[i].text =
          element.desc.toString();
      mrnFinalApprovalController.Remarks_ListController[i].text =
          element.remarks.toString();
      i++;
    });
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
          body: Stack(
            children: [
              SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                            ),),
                        ],
                      ),
                    ),

                    Container(
                      margin: const EdgeInsets.only(top: 5, left: 10, right: 10),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          side: const BorderSide(color: Colors.white70, width: 1),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 3,
                        child: Padding(
                          padding:
                          const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                          child: TextFormField(
                            readOnly: true,
                            controller: mrnFinalApprovalController.RequestNoText,
                            cursorColor: Colors.black,
                            style: const TextStyle(color: Colors.black),
                            decoration: const InputDecoration(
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

                    CommonDateFields(
                      date1: CommonDateFieldConfig(
                        title: "Request Date",
                        value: mrnFinalApprovalController.RequestDateText.text,
                        controller: mrnFinalApprovalController.RequestDateText,
                        selectable: false,
                      ),
                      date2: CommonDateFieldConfig(
                        title: "Due Date",
                        value: mrnFinalApprovalController.DueDateText.text,
                        controller: mrnFinalApprovalController.DueDateText,
                        selectable: true,
                        initialDate:DateTime.tryParse(
                          mrnFinalApprovalController.DueDateText.text,
                        ) ??
                            DateTime.now(),

                        firstDate: DateTime.tryParse(
                          mrnFinalApprovalController.RequestDateText.text,
                        ) ??
                            DateTime.now(),

                        lastDate: DateTime(2100),

                        onChanged: (date) {
                       setState(() {
                         mrnFinalApprovalController.DueDateText.text =
                             CommonDateUtils.formatApiDate(date);
                       });
                        },
                      ),
                    ),

                    CommonDateFields(
                      date1: CommonDateFieldConfig(
                        title: "Approval Date",
                        value: mrnFinalApprovalController.ApprovalDateText.text,
                        controller: mrnFinalApprovalController.ApprovalDateText,
                        selectable: false,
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
                              // await projectController.getProjectList(context, 0);

                              // if(mrnFinalApprovalController.screenCheck == "PendingScreen"){
                              //
                              // }
                              // else{
                              //   setState(() {
                              //     bottomsheetControllers.ProjectName(context, projectController.getdropDownvalue.value );
                              //   });
                              // }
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
                            onTap: () {
                              // setState(() {
                              //   bottomsheetControllers.SiteName(context, siteController.getSiteDropdownvalue.value);
                              // });
                            },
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
                            controller: mrnFinalApprovalController.ReqremarksText,
                            cursorColor: Colors.black,
                            style: TextStyle(color: Colors.black),
                            decoration: InputDecoration(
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
                        child: Padding(
                          padding: const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                          child: TextFormField(
                            // autovalidateMode: AutovalidateMode.onUserInteraction,
                            readOnly: false,
                            controller: mrnFinalApprovalController.ApprovalremarksText,
                            cursorColor: Colors.black,
                            style: TextStyle(color: Colors.black),
                            decoration: const InputDecoration(
                              contentPadding: EdgeInsets.zero,
                              border: InputBorder.none,
                              labelText: "Approval Remarks",
                              labelStyle: TextStyle(color: Colors.grey, fontSize: RequestConstant.Lable_Font_SIZE),
                              prefixIconConstraints:
                              BoxConstraints(minWidth: 0, minHeight: 0),
                              prefixIcon: Padding(padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8), child: ConstIcons.preparedBy
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    if (mrn_request_controller.checkApprovalLevelData.any(
                          (element) =>
                      element["screenName"] == "MRN" &&
                          element["isPreApproval"] == true,
                    )) Container(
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
                            controller: mrnFinalApprovalController.ApprovedbyText,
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
                            controller: mrnFinalApprovalController.VerifiedbyText,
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
                            controller: mrnFinalApprovalController.PreparedbyText,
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
                                          Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) => MrnfinalItemList()));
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


            ],
          ),

        ),
      ),
    );
  }


}
