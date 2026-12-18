import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nicon/utilities/apiconstant.dart';
import '../controller/man_power_controller.dart';
import '../controller/mrn_request_indent_controller.dart';
import '../controller/mrnrequest_preIndent_controller.dart';
import '../controller/projectcontroller.dart';
import '../controller/sitecontroller.dart';
import '../utilities/baseutitiles.dart';
import '../utilities/requestconstant.dart';

class RequestType_Alert extends StatefulWidget {
  final String? type;
  const RequestType_Alert({Key? key,  this.type}) : super(key: key);

  @override
  State<RequestType_Alert> createState() => _RequestType_AlertState();
}

class _RequestType_AlertState extends State<RequestType_Alert> {

  MRN_Request_Controller mrn_request_controller = Get.put(MRN_Request_Controller());
  MRNRequest_PreIndent_Controller mrnRequest_PreIndent_Controller = Get.put(MRNRequest_PreIndent_Controller());
  ProjectController projectcontroller = Get.put(ProjectController());
  SiteController siteController = Get.put(SiteController());
  ManPowerController manPowerController=Get.put(ManPowerController());

  late final List<String> list;

  @override
  void initState() {
    super.initState();

    list = widget.type == "Mrn Type"
        ? ["Direct", "Against Boq"]
        : !AppClient.isSME
        ? ["Asset Materials", "Accessories","Against SO"]
        : ["General Items", "Asset Materials"];
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding: const EdgeInsets.all(5.0),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(10.0)),
      ),
      content: SingleChildScrollView(
        child: Container(
          child: Column(
            children: <Widget>[
              Container(
                height: BaseUtitiles.getheightofPercentage(context, 4),
                color: Theme.of(context).primaryColor,
                child:  Center(child: Text(widget.type == "Mrn Type"?"Mrn Type":"Request Type",style: TextStyle(color: Colors.white),)),
              ),

              Container(
                margin: const EdgeInsets.only(top: 20),
                width: BaseUtitiles.getWidthtofPercentage(context, 80),
                height: BaseUtitiles.getheightofPercentage(context,12),
                child: ListView.builder(
                    itemCount: list.length,
                    itemBuilder: (BuildContext context, int index) {
                      return InkWell(
                        onTap: () async {
                          manPowerController.selectedIds.value = [];
                          manPowerController.manpowerLevel3ItemList.value = [];

                          if(widget.type == "Mrn Type"){
                            mrn_request_controller.MrnTypeController.text = list[index];
                            mrn_request_controller.MrnType.value = list[index]=="Direct"?"0":"1";
                          }else {
                            await mrn_request_controller
                                .delete_MaterialIntent_itemlist_Table();

                            mrn_request_controller.Material_itemview_GetDbList
                                .clear();

                            projectcontroller.projectname.text = "--SELECT--";
                            projectcontroller.selectedProjectId.value = 0;

                            siteController.Sitename.text = "--SELECT--";
                            siteController.selectedsiteId.value = 0;

                            mrn_request_controller.subHeadController.text = "--SELECT--";
                            mrn_request_controller.subHeadId.value = 0;

                            mrn_request_controller.MrnTypeController.text= "--SELECT--";
                            mrn_request_controller.MrnType.value= "0";

                            await mrnRequest_PreIndent_Controller
                                .delete_MaterialIntent_itemlist_Table();

                            mrnRequest_PreIndent_Controller
                                .Material_itemview_GetDbList.clear();

                            String typeName;
                            String typeValue;

                            if (!AppClient.isSME) {

                              final isAsset = index == 0;
                              final isAccessories = index == 1;

                              typeName = isAsset
                                  ? "Asset Materials"
                                  : isAccessories
                                  ? "Accessories"
                                  : "Against SO";

                              typeValue = isAsset
                                  ? "CP"
                                  : isAccessories
                                  ? "PO"
                                  : "SO";
                            }
                            else {

                              final isGeneral = index == 0;

                              typeName = isGeneral
                                  ? "General Items"
                                  : "Asset Materials";

                              typeValue = isGeneral ? "PO" : "CP";
                            }

                            mrn_request_controller.ReqTypeController.text =
                                typeName;
                            mrn_request_controller.ReqType.value = typeValue;

                            mrnRequest_PreIndent_Controller.ReqTypeController
                                .text = typeName;
                            mrnRequest_PreIndent_Controller.ReqType.value =
                                typeValue;
                          }
                          if (mounted) {
                            Navigator.pop(context);
                          }
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Column(
                              mainAxisAlignment:
                              MainAxisAlignment.center,
                              children: <Widget>[
                                Container(
                                    width: BaseUtitiles.getWidthtofPercentage(context, 60),
                                    child: Text(list[index].toString(), textAlign: TextAlign.center,style: const TextStyle(fontSize: RequestConstant.ALERT_Font_SIZE,fontWeight: FontWeight.bold),)),
                                Divider(color: Theme.of(context).primaryColorLight,)
                              ],
                            ),
                          ],
                        ),
                      );
                    }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RequestType_AlertNew extends StatefulWidget {
  final String? type;
  const RequestType_AlertNew({Key? key,  this.type}) : super(key: key);

  @override
  State<RequestType_AlertNew> createState() => _RequestType_AlertNewState();
}

class _RequestType_AlertNewState extends State<RequestType_AlertNew> {

  MRN_Request_Controller mrn_request_controller = Get.put(MRN_Request_Controller());
  MRNRequest_PreIndent_Controller mrnRequest_PreIndent_Controller = Get.put(MRNRequest_PreIndent_Controller());
  ProjectController projectcontroller = Get.put(ProjectController());
  SiteController siteController = Get.put(SiteController());

  late final List<String> list;

  @override
  void initState() {
    super.initState();

    list = ["Asset Materials", "Accessories","Against SO"];
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding: const EdgeInsets.all(5.0),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(10.0)),
      ),
      content: SingleChildScrollView(
        child: Container(
          child: Column(
            children: <Widget>[
              Container(
                height: BaseUtitiles.getheightofPercentage(context, 4),
                color: Theme.of(context).primaryColor,
                child:  Center(child: Text("Request Type",style: TextStyle(color: Colors.white),)),
              ),

              Container(
                margin: const EdgeInsets.only(top: 20),
                width: BaseUtitiles.getWidthtofPercentage(context, 80),
                height: BaseUtitiles.getheightofPercentage(context,12),
                child: ListView.builder(
                    itemCount: list.length,
                    itemBuilder: (BuildContext context, int index) {
                      return InkWell(
                        onTap: () async {
                            await mrn_request_controller
                                .delete_MaterialIntent_itemlist_Table();

                            mrn_request_controller.Material_itemview_GetDbList
                                .clear();

                            projectcontroller.projectname.text = "--SELECT--";
                            projectcontroller.selectedProjectId.value = 0;

                            siteController.Sitename.text = "--SELECT--";
                            siteController.selectedsiteId.value = 0;

                            mrn_request_controller.subHeadController.text = "--SELECT--";
                            mrn_request_controller.subHeadId.value = 0;

                            mrn_request_controller.MrnTypeController.text= "--SELECT--";
                            mrn_request_controller.MrnType.value= "0";

                            mrn_request_controller.SalesOrderNoController.text = "--SELECT--";
                            mrn_request_controller.selectedsalesOrdNoId.value = 0;

                            await mrnRequest_PreIndent_Controller
                                .delete_MaterialIntent_itemlist_Table();

                            mrnRequest_PreIndent_Controller
                                .Material_itemview_GetDbList.clear();

                            final isAsset = index == 0;
                            final isAccessories = index == 1;

                            final typeName = isAsset
                                ? "Asset Materials" : isAccessories ? "Accessories"
                                : "Against SO";

                            final typeValue = isAsset ? "CP" : isAccessories ?  "PO" : "SO";

                            mrn_request_controller.ReqTypeController.text =
                                typeName;
                            mrn_request_controller.ReqType.value = typeValue;

                            mrnRequest_PreIndent_Controller.ReqTypeController
                                .text = typeName;
                            mrnRequest_PreIndent_Controller.ReqType.value =
                                typeValue;
                          if (mounted) {
                            Navigator.pop(context);
                          }
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Column(
                              mainAxisAlignment:
                              MainAxisAlignment.center,
                              children: <Widget>[
                                Container(
                                    width: BaseUtitiles.getWidthtofPercentage(context, 60),
                                    child: Text(list[index].toString(), textAlign: TextAlign.center,style: const TextStyle(fontSize: RequestConstant.ALERT_Font_SIZE,fontWeight: FontWeight.bold),)),
                                Divider(color: Theme.of(context).primaryColorLight,)
                              ],
                            ),
                          ],
                        ),
                      );
                    }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}