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

class SalaryDetailsPaySlip extends StatefulWidget {
  final String heading;
  const SalaryDetailsPaySlip({Key? key,required this.heading}) : super(key: key);

  @override
  State<SalaryDetailsPaySlip> createState() => _SalaryDetailsPaySlipState();
}

class _SalaryDetailsPaySlipState extends State<SalaryDetailsPaySlip> {
  final _formKey = GlobalKey<FormState>();
  ReportsController reportsController = Get.put(ReportsController());
  BottomsheetControllers bottomsheetControllers = Get.put(BottomsheetControllers());
  LoginController loginController = Get.put(LoginController());

  @override
  void initState() {
    var duration = const Duration(seconds: 0);
    Future.delayed(duration, () async {
      reportsController.companyName.text = "--ALL--";
      reportsController.selectedCompanyId.value = 0;
      reportsController.designationName.text = "--ALL--";
      reportsController.selectedDesigId.value = 0;
      reportsController.salaryMonthName.text = "--ALL--";
      reportsController.selectedSalaryMonthId.value = 0;
      if (loginController.user.value.userType == "A") {
        reportsController.employeeName.text = "--ALL--";
        reportsController.selectedEmpId.value = 0;
      } else {
        reportsController.employeeName.text = loginController.user.value.empName.toString();
        reportsController.selectedEmpId.value = loginController.user.value.empId!;
      }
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

                const SizedBox(height: 40),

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
                      padding:
                      const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                      child: TextFormField(
                        readOnly: true,
                        controller: reportsController.companyName,
                        autovalidateMode: AutovalidateMode.always,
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
                          if (value!.isEmpty || value == "--ALL--") {
                            return '\u26A0 ${RequestConstant.VALIDATE}';
                          }
                          return null;
                        },
                        onTap: () async {
                          await reportsController.getCompanyReportList(type: "MRNReqTracker");
                          bottomsheetControllers.CompanyName(context, reportsController.getCompanyDropDownvalue.value,type: "mrnReqTracker");
                        },
                      ),
                    ),
                  ),
                ),

                // Container(
                //   margin: EdgeInsets.only(top: 5, left: 10, right: 10),
                //   child: Card(
                //     shape: RoundedRectangleBorder(
                //       side: BorderSide(color: Colors.white70, width: 1),
                //       borderRadius: BorderRadius.circular(15),
                //     ),
                //     elevation: 3,
                //     child: Padding(
                //       padding:
                //       const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                //       child: TextFormField(
                //         readOnly: true,
                //         controller: reportsController.designationName,
                //         cursorColor: Colors.black,
                //         style: const TextStyle(color: Colors.black),
                //         decoration: const InputDecoration(
                //           contentPadding: EdgeInsets.zero,
                //           border: InputBorder.none,
                //           labelText: "Designation",
                //           labelStyle: TextStyle(
                //               color: Colors.grey,
                //               fontSize: RequestConstant.Lable_Font_SIZE),
                //           prefixIconConstraints:
                //           BoxConstraints(minWidth: 0, minHeight: 0),
                //           prefixIcon: Padding(
                //               padding: EdgeInsets.symmetric(
                //                   vertical: 8, horizontal: 8),
                //               child: ConstIcons.namethrough
                //           ),
                //         ),
                //         onTap: () async {
                //           await reportsController.getDesignationList();
                //           bottomsheetControllers.Designation(context, reportsController.getDesignationDropDown.value);
                //         },
                //       ),
                //     ),
                //   ),
                // ),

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
                        controller: reportsController.employeeName,
                        cursorColor: Colors.black,
                        style: const TextStyle(color: Colors.black),
                        decoration: const InputDecoration(
                          contentPadding: EdgeInsets.zero,
                          border: InputBorder.none,
                          labelText: "Employee Name",
                          labelStyle: TextStyle(
                              color: Colors.grey,
                              fontSize: RequestConstant.Lable_Font_SIZE),
                          prefixIconConstraints:
                          BoxConstraints(minWidth: 0, minHeight: 0),
                          prefixIcon: Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 8),
                              child: ConstIcons.staffName

                          ),
                        ),
                        onTap: () async {
                          if(loginController.user.value.userType == "A") {
                            await reportsController.getEmployeeReportList();
                            bottomsheetControllers.EmployeeName(context, reportsController.getEmployeeDropDownvalue.value);
                          }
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
                        controller: reportsController.salaryMonthName,
                        cursorColor: Colors.black,
                        style: const TextStyle(color: Colors.black),
                        decoration: const InputDecoration(
                          contentPadding: EdgeInsets.zero,
                          border: InputBorder.none,
                          labelText: "Salary Month",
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
                        onTap: () async {
                          await reportsController.getSalaryMonthList();
                          bottomsheetControllers.SalaryMonth(context, reportsController.getSalaryMonthDropDown.value);
                        },
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                InkWell(
                  onTap: () async {
                    if (_formKey.currentState!.validate()) {
                      download(reportsController.selectedEmpId.value,reportsController.selectedDesigId.value,reportsController.selectedSalaryMonthId.value,reportsController.selectedCompanyId.value);
                    }
                  },
                  child: Center(
                    child: Container(
                      width: 155,
                      height: BaseUtitiles.getheightofPercentage(context, 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Theme.of(context).primaryColor,
                      ),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.all(5),
                      child: const Text(
                        "Generate Payslip",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: RequestConstant.Lable_Font_SIZE,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
  download(empId,desId,salMonthId,companyId){
    launch(ApiConstant.Web_URL + 'mobile-staff-salary-payslip-report?empId=$empId&destId=$desId&salMonth=$salMonthId&companyId=$companyId&access_token=${loginController.user.value.accessToken}');
    print(ApiConstant.Web_URL + 'mobile-staff-salary-payslip-report?empId=$empId&destId=$desId&salMonth=$salMonthId&companyId=$companyId&access_token=${loginController.user.value.accessToken}');
  }

}
