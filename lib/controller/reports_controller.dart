import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nicon/models/subcontract_dropdown_model.dart';
import '../models/materialwise_materialdropdown_model.dart';
import '../models/supplierdropwon_model.dart';
import '../provider/common_provider.dart';
import '../provider/reports_provider.dart';
import '../utilities/baseutitiles.dart';
import '../utilities/requestconstant.dart';
import 'logincontroller.dart';
import '../models/project_dropdownlist_model.dart';


class ReportsController extends GetxController{


  LoginController loginController=Get.put(LoginController());

  final projectname = TextEditingController();
  final sitename = TextEditingController();
  final Subheadername = TextEditingController();
  final suppliername = TextEditingController();
  final subcontractorname = TextEditingController();
  final companyName = TextEditingController();
  final employeeName = TextEditingController();
  final designationName = TextEditingController();
  final salaryMonthName = TextEditingController();

  //---Projects--
  RxList getProjectdropDownvalue=[].obs;
  RxInt selectedProjectId = 0.obs;

  //---Sites--
  RxList getSiteDropdownvalue = [].obs;
  RxInt selectedsiteId = 0.obs;

  //---Supplier--
  RxList supplierListDropdown = [].obs;
  RxInt selectedsuppliertId = 0.obs;


  //---Subcontractor--
  RxList getdropDownvalue=[].obs;
  RxInt selectedSubcontId = 0.obs;

  //---Material--
  RxList getMaterialdropDownvalue = [].obs;
  RxInt materialDropdowntId = 0.obs;
  RxBool validateProject = false.obs;

  //---Company--
  RxList getCompanyDropDownvalue=[].obs;
  RxInt selectedCompanyId = 0.obs;
  RxInt selectedEmpId = 0.obs;
  RxInt selectedDesigId = 0.obs;
  RxInt selectedSalaryMonthId = 0.obs;
  RxList getEmployeeDropDownvalue=[].obs;
  RxList getDesignationDropDown=[].obs;
  RxList getSalaryMonthDropDown=[].obs;
  RxList subBillOverAllList = [].obs;

  final mrnTracker_Type_Controller = TextEditingController();
  RxString mrn_Track_type_DPR = "".obs;
  //-------------Get Projects Reports---------------

  Future getReportProjectList({String? type,String? Url}) async {
    getProjectdropDownvalue.value=[];
    final value = await CommonProvider.getproject(type:type,companyId:selectedCompanyId.value);
    if (value != null ) {
    if(value.success == true) {
      getProjectdropDownvalue.value = value.result!;
      if(Url == "Report" || type=="mrnReqTracker"){
        getProjectdropDownvalue.value.insert(
          0,
          Result(projectId: 0, project: "--ALL--"),
        );
      }
      else{
        getProjectdropDownvalue.value.insert(
        0,
        Result(projectId: 0, project: "--SELECT--"),
      );
      }

    }
    else {
      BaseUtitiles.showToast(value.message ?? 'Something went wrong..');
    }
    }
    else{
      BaseUtitiles.showToast('Something went wrong..');
    }
  }

  Future getReportMaterialList({type}) async {
    getMaterialdropDownvalue.value=[];
    final value = await ReportsProvider.getReportMrnMaterial(type);
    if (value != null ) {
      if(value.success == true) {
        getMaterialdropDownvalue.value = value.result!;
        getMaterialdropDownvalue.value.insert(
          0,
          MaterialNameResult(id: 0, materialName: "--ALL--"),
        );
      }
      else {
        BaseUtitiles.showToast(value.message ?? 'Something went wrong..');
      }
    }
    else{
      BaseUtitiles.showToast('Something went wrong..');
    }
  }

  //---------------Get Sites Reports-------------

  Future getSiteReportList(BuildContext context,int pId) async {
    getSiteDropdownvalue.value.clear();
    final value = await ReportsProvider.getsiteReports(pId);
    if (value != null ) {
      if(value.success == true)
        {
          getSiteDropdownvalue.value = value.result!;
        }
      else {
        BaseUtitiles.showToast(value.message ?? 'Something went wrong..');
      }
    }
    else{
      BaseUtitiles.showToast('Something went wrong..');
    }
  }


  //------------Get Supplier Reports----------



  Future getSupplierReportList({type}) async {
    supplierListDropdown.value.clear();
    final value = await ReportsProvider.getsupplierReports(type);
    if (value != null ) {
      if(value.success == true) {
        supplierListDropdown.value = value.response!;
        supplierListDropdown.value.insert(
          0,
          SupplierResponse(id: 0, supplierName: "--ALL--"),
        );
      }else {
        BaseUtitiles.showToast(value.message ?? 'Something went wrong..');
      }
    }
    else{
      BaseUtitiles.showToast('Something went wrong..');
    }
  }


 //------------Get Subcontractor Reports----------

  Future getSubcontactorReportList() async {
    getdropDownvalue.value=[];
    final value = await ReportsProvider.getsubcontactorReports();
    if (value != null ) {
      if(value.success == true) {
        getdropDownvalue.value = value.result!;
        getdropDownvalue.value.insert(
          0,
          SubcontResult(subContId: 0, subContName: "--ALL--"),
        );
      }else {
        BaseUtitiles.showToast(value.message ?? 'Something went wrong..');
      }
    }
    else{
      BaseUtitiles.showToast('Something went wrong..');
    }
  }

  //------------Get Company Reports----------

  Future<void> getCommonReportList({
    required String apiType,
    required List<dynamic> targetList,
    required String nameKey,
    String? type,
    String? defaultValue,
    int? companyId
  }) async {
    targetList.clear();

    final value = await ReportsProvider.getSalaryDetailsReports(apiType,companyId);

    if (value != null) {
      if (value["success"] == true) {
        if (value["result"] != null) {
          targetList.assignAll(
            List<Map<String, dynamic>>.from(value["result"]),
          );

          if (defaultValue != null) {
            targetList.insert(0, {
              "id": 0,
              nameKey: defaultValue,
            });
          }
        } else {
          BaseUtitiles.showToast("No Record Found..");
        }
      } else {
        BaseUtitiles.showToast(
          value["message"] ?? 'Something went wrong..',
        );
      }
    } else {
      BaseUtitiles.showToast('Something went wrong..');
    }
  }

  Future getCompanyReportList({type}) async {
    await getCommonReportList(
      apiType: "company",
      targetList: getCompanyDropDownvalue.value,
      nameKey: "companyName",
      defaultValue: type == "MRNReqTracker"
          ? "--ALL--"
          : type == "WorkOrder"
          ? null
          : "--SELECT--",
    );
  }
  Future getEmployeeReportList() async {
    await getCommonReportList(
      apiType: "employee",
      targetList: getEmployeeDropDownvalue.value,
      nameKey: "staffName",
      defaultValue: "--ALL--",
    );
  }
  Future getDesignationList() async {
    await getCommonReportList(
      apiType: "designation",
      targetList: getDesignationDropDown.value,
      nameKey: "designationName",
      defaultValue: "--ALL--",
    );
  }
  Future getSalaryMonthList() async {
    await getCommonReportList(
      apiType: "salaryMonth",
      targetList: getSalaryMonthDropDown.value,
      nameKey: "SalMt",
      defaultValue: "--ALL--",
      companyId: selectedCompanyId.value
    );
  }

  Future getSubBillOverAllReportList() async {
    subBillOverAllList.value=[];
    var response = await ReportsProvider.getSubContBillOverAllList(
        selectedCompanyId.value,
        selectedProjectId.value,
        selectedSubcontId.value);
    if (response != null) {
      if (response["success"] == true) {
        if (response["result"]!.isNotEmpty) {
          subBillOverAllList.assignAll(response["result"]!);
        } else {
          BaseUtitiles.showToast("No Data Found");
        }
      } else {
        BaseUtitiles.showToast(response["message"] ?? "Something went wrong..");
      }
    } else {
      BaseUtitiles.showToast("Something went wrong..");
    }
  }

}