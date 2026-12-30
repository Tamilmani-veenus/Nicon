import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../app_theme/app_colors.dart';
import '../../constants/ui_constant/icons_const.dart';
import '../../controller/bottomsheet_Controllers.dart';
import '../../controller/logincontroller.dart';
import '../../controller/reports_controller.dart';
import '../../utilities/apiconstant.dart';
import '../../utilities/baseutitiles.dart';
import '../../utilities/requestconstant.dart';

class SubContBillSummaryOverAllRpt extends StatefulWidget {
  final String heading;
  const SubContBillSummaryOverAllRpt({Key? key,required this.heading}) : super(key: key);

  @override
  State<SubContBillSummaryOverAllRpt> createState() => _SubContBillSummaryOverAllRptState();
}

class _SubContBillSummaryOverAllRptState extends State<SubContBillSummaryOverAllRpt> {
  ReportsController reportsController = Get.put(ReportsController());
  BottomsheetControllers bottomsheetControllers = Get.put(BottomsheetControllers());
  LoginController loginController = Get.put(LoginController());

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    var duration = const Duration(seconds: 0);
    Future.delayed(duration, () async {
      reportsController.subBillOverAllList.value=[];
      reportsController.companyName.text = "--SELECT--";
      reportsController.selectedCompanyId.value = 0;
      reportsController.projectname.text = "--ALL--";
      reportsController.selectedProjectId.value = 0;
      reportsController.subcontractorname.text = "--ALL--";
      reportsController.selectedSubcontId.value = 0;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: Setmybackground,
        body: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                  margin: EdgeInsets.only(top: 10, left: 10, right: 10),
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
                        autovalidateMode: AutovalidateMode.always,
                        readOnly: true,
                        controller: reportsController.companyName,
                        cursorColor: Colors.black,
                        style: const TextStyle(color: Colors.black),
                        decoration: const InputDecoration(
                          contentPadding: EdgeInsets.zero,
                          border: InputBorder.none,
                          labelText: "Company Name",
                          labelStyle: TextStyle(
                              color: Colors.grey,
                              fontSize: RequestConstant.Lable_Font_SIZE),
                          prefixIconConstraints:
                          BoxConstraints(minWidth: 0, minHeight: 0),
                          prefixIcon: Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 8),
                              child: ConstIcons.billType
                          ),
                        ),
                        validator: (value) {
                          if (value == "--SELECT--") {
                            return '\u26A0 ${RequestConstant.VALIDATE}';
                          }
                          return null;
                        },
                        onTap: () async {
                          await reportsController.getCompanyReportList();
                          bottomsheetControllers.CompanyName(context, reportsController.getCompanyDropDownvalue.value,type: "mrnReqTracker");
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
                        controller: reportsController.projectname,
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
                        onTap: () async {
                          await reportsController.getReportProjectList(type: "mrnReqTracker");
                          bottomsheetControllers.projectNameReport(context, reportsController.getProjectdropDownvalue.value);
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
                        controller: reportsController.subcontractorname,
                        cursorColor: Colors.black,
                        style: TextStyle(color: Colors.black),
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.zero,
                          border: InputBorder.none,
                          labelText: "Subcontractor Name",
                          labelStyle: TextStyle(
                              color: Colors.grey,
                              fontSize: RequestConstant.Lable_Font_SIZE),
                          prefixIconConstraints:
                          BoxConstraints(minWidth: 0, minHeight: 0),
                          prefixIcon: Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 8),
                              child: ConstIcons.subcontractorName

                          ),
                        ),
                        onTap: () async {
                          await reportsController.getSubcontactorReportList();
                          bottomsheetControllers.subcontractorNameReport(context, reportsController.getdropDownvalue.value);
                        },
                      ),
                    ),
                  ),
                ),

                Container(
                  margin: EdgeInsets.only(top: 10,),
                  child: IntrinsicHeight(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: <Widget>[
                        InkWell(
                          child: Container(
                            margin: EdgeInsets.only(left: 20, right: 20, top: 10),
                            height: BaseUtitiles.getheightofPercentage(context, 4),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(10)),
                              color:  Theme.of(context).primaryColor,
                            ),
                            alignment: Alignment.center,
                            child:
                            Padding(
                              padding: const EdgeInsets.all(5),
                              child: Text("List View",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: RequestConstant.Lable_Font_SIZE,
                                    color:  Colors.white),
                              ),
                            ),
                          ),
                          onTap: () async {
                            if(_formKey.currentState!.validate()){
                              reportsController.subBillOverAllList.value=[];
                              await reportsController.getSubBillOverAllReportList();
                            }
                          },
                        ),

                        VerticalDivider(
                          color: Colors.grey.shade400,
                          width: 5,
                          thickness: 2,
                          indent: 15,
                          endIndent: 8, //Spacing at the bottom of divider.
                        ),

                        InkWell(
                          child: Container(
                            margin: EdgeInsets.only(left: 20, right: 20, top: 10),
                            height: BaseUtitiles.getheightofPercentage(context, 4),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(10)),
                              color: Theme.of(context).primaryColor,
                            ),
                            alignment: Alignment.center,
                            child:
                            Padding(
                              padding: const EdgeInsets.all(5),
                              child: Text("PDF Download",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: RequestConstant.Lable_Font_SIZE,
                                    color: Colors.white
                                ),
                              ),
                            ),
                          ),
                          onTap: () async {
                            if(_formKey.currentState!.validate()){
                              download(
                                  reportsController.selectedCompanyId.value,
                                  reportsController.selectedProjectId.value,
                                  reportsController.selectedSubcontId.value
                                 );
                            }
                          },
                        ),

                      ],
                    ),
                  ),
                ),

                SizedBox(height: BaseUtitiles.getheightofPercentage(context, 2),),

                ListDetails(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget ListDetails(context){
    return Container(
      height:BaseUtitiles.getheightofPercentage(context,45),
      width: BaseUtitiles.getWidthtofPercentage(context,100),
      child: Obx(()=>ListView.builder(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: ScrollPhysics(),
          itemCount: reportsController.subBillOverAllList.value.length,
          itemBuilder: (context, index) {
            return InkWell(
              onTap: (){
                showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return SubContBillSummaryOverAllPopup(list:reportsController.subBillOverAllList.value,workNo:reportsController.subBillOverAllList.value[index]["WorkNo"]);
                    });
              },
              child: Container(
                margin: EdgeInsets.only(left: 5, right: 5, top: 5, bottom: 5),
                child: Card(
                  elevation: 3,
                  color: Colors.white,
                  child: Container(
                    margin: EdgeInsets.only(left: 10, right: 3, top: 10, bottom: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: <Widget>[

                        Container(
                          margin: EdgeInsets.only( right: 10),
                          child: Row(
                            mainAxisAlignment:
                            MainAxisAlignment.start,
                            children: <Widget>[
                              Text(reportsController.subBillOverAllList.value[index]["WorkNo"].toString(),style: TextStyle(color: Theme.of(context).primaryColor,fontWeight: FontWeight.bold),),
                            ],
                          ),
                        ),
                        SizedBox(height: 5,),
                        Row(
                          children: [
                            Expanded(
                                flex: 2,
                                child: Text("Company Name",style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold))),

                            Expanded(
                              flex: 3,
                              child: Text(
                                reportsController.subBillOverAllList.value[index]["CompanyName"].toString(),style: TextStyle(color: Colors.black),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 5,),
                        Row(
                          children: [
                            Expanded(
                                flex: 2,
                                child: Text("Project Name",style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold))),

                            Expanded(
                              flex: 3,
                              child: Text(
                                reportsController.subBillOverAllList.value[index]["ProjectName"].toString(),style: TextStyle(color: Colors.black),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 5,),
                        Row(
                          children: [
                            Expanded(
                                flex: 2,
                                child: Text("Subcontractor Name",style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold))),

                            Expanded(
                              flex: 3,
                              child: Text(
                                reportsController.subBillOverAllList.value[index]["SubcontractName"].toString(),style: TextStyle(color: Colors.black),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
      ),
    );
  }

  download(int compId,int pId,int subId){
    launch("${ApiConfig.WebURL}mobile-subcontractor-bill-summary?CompanyId=$compId&ProjectId=$pId&SubContractorId=$subId&ReportType=1&GroupBy=B&access_token=${loginController.user.value.accessToken}");
    print("${ApiConfig.WebURL}mobile-subcontractor-bill-summary?CompanyId=$compId&ProjectId=$pId&SubContractorId=$subId&ReportType=1&GroupBy=B&access_token=${loginController.user.value.accessToken}");
  }

}


class SubContBillSummaryOverAllPopup extends StatelessWidget {
  const SubContBillSummaryOverAllPopup({
    Key? key,
    required this.list,
    required this.workNo,
  }) : super(key: key);

  final List list;
  final String workNo;

  @override
  Widget build(BuildContext context) {
    final data = list.isNotEmpty ? list.first : {};

    Widget summaryItem(String title, String value, IconData icon) {
      return Expanded(
        child: Container(
          padding: const EdgeInsets.all(10),
          margin: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: const Color(0xFFF7F7FA),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, size: 15, color: Theme.of(context).primaryColor),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 7),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return AlertDialog(
      backgroundColor: Colors.white,
      contentPadding: const EdgeInsets.all(15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      titlePadding: const EdgeInsets.all(0),
      title: Container(
        padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 15),
        decoration: BoxDecoration(
          color: Theme.of(context).primaryColor,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(12),
          ),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.receipt_long,
              color: Colors.white,
              size: 20,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                workNo,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            InkWell(
              onTap: () => Navigator.pop(context),
              child: const Icon(
                Icons.close,
                color: Colors.white,
                size: 20,
              ),
            ),
          ],
        ),
      ),
      content: SizedBox(
        width: BaseUtitiles.getWidthtofPercentage(context, 85),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                summaryItem(
                  "Net Bill",
                  data["FinalBillAmount"].toString(),
                  Icons.receipt,
                ),
                summaryItem(
                  "Advance",
                  data["AdvanceAmount"].toString(),
                  Icons.account_balance_wallet_outlined,
                ),
              ],
            ),
            Row(
              children: [
                summaryItem(
                  "Other Deduction",
                  data["OtherDeductionAmount"].toString(),
                  Icons.remove_circle_outline,
                ),
                summaryItem(
                  "Net Pay",
                  data["NetPayAmount"].toString(),
                  Icons.payments_outlined,
                ),
              ],
            ),
            Row(
              children: [
                summaryItem(
                  "Payment Issued",
                  data["PayIssuedAmount"].toString(),
                  Icons.check_circle_outline,
                ),
                summaryItem(
                  "Payment Balance",
                  data["PayBalanceAmount"].toString(),
                  Icons.account_balance_outlined,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
