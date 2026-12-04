import 'dart:async';

import 'package:nawiriapp/core/models/customer_wf.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/themes/app_theme.dart';
import '../../../core/utils/utils.dart';

class CustomerApprovalListScreen extends StatefulWidget {
  const CustomerApprovalListScreen({super.key});

  @override
  State<CustomerApprovalListScreen> createState() =>
      _CustomerApprovalListScreenState();
}

class _CustomerApprovalListScreenState
    extends State<CustomerApprovalListScreen> {
  List<CustomerWF>? approvalList;
  String userRole = "role";
  String userName = "name";
  String branchName = "branch";
  late Timer _inactivityTimer;
  void _startInactivityTimer() {
    _inactivityTimer = Timer(Duration(minutes: 4), () {
      Navigator.of(context)
          .pushNamedAndRemoveUntil("/login", (route) => false);
    });
  }
  void _resetInactivityTimer() {
    _inactivityTimer.cancel();
    _startInactivityTimer();
  }

  Future<void> fetchUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      userRole = prefs.getString('user_role')?.toUpperCase() ?? '';
      print("role $userRole");
      // userRole = "unit manager";

      userName = prefs.getString('agent_name') ?? '';
      branchName = prefs.getString("branch") ?? '';
      print("branch $branchName");
    });
  }

  bool fetchingList = true;

  @override
  void initState() {
    super.initState();


    fetchUser();
    fetchApprovalList().then((value) {
      List<CustomerWF> filteredList = [];
      filteredList = value.where((workflow) => workflow.buName.toLowerCase() == branchName.toLowerCase()).toList();
      // filteredList = value;
      print("BUNAME LIST2 : $filteredList");
      // if(userRole.toLowerCase() == "credit officer"){
      //   filteredList = value.where((workflow) => workflow.status.toLowerCase() == "authorized").toList();
      // } else

      if(userRole.toLowerCase() == "unit manager"){
        filteredList = filteredList.where((workflow) => workflow.status.toLowerCase() == "sanctioned" || workflow.status.toLowerCase() == "authorized").toList();
      } else if(userRole.toLowerCase() == "collections officer"){
        filteredList = filteredList.where((workflow) => workflow.status.toLowerCase() == "submitted").toList();
      } else {
        filteredList = filteredList;
      }
      setState(() {
        approvalList = filteredList;
        fetchingList = false;
      });
    });

    _startInactivityTimer();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            title: Text(
              "Customer Approval",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: const Color.fromRGBO(0, 82, 180, 1),
                  fontSize: 18),
              textAlign: TextAlign.start,
            ),
            leading: IconButton(
                onPressed: () {
                  Navigator.of(context).pushReplacementNamed('/home');
                },
                icon: const Icon(Icons.arrow_back_sharp,
                    color: AppTheme.buttonColor)),
            systemOverlayStyle: const SystemUiOverlayStyle(
              statusBarColor: Colors.white,
              statusBarIconBrightness: Brightness.dark,
            )),
        body: GestureDetector(
          onTap: () {
            _resetInactivityTimer();
          },
          child: Theme(
            data: Theme.of(context).copyWith(
                colorScheme:
                    const ColorScheme.light(primary: AppTheme.buttonColor)),
            child: fetchingList
                ? const Center(
                    child: SizedBox(
                      height: 30,
                      width: 30,
                      child: CircularProgressIndicator(
                        color: AppTheme.primaryColor,
                        strokeWidth: 2.0,
                      ),
                    ),
                  )
                : approvalList!.length > 0 ?Padding(
                  padding: kIsWeb? EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.13): const EdgeInsets.all(8.0),
                  child: ListView.builder(
                      shrinkWrap: true,
                      reverse: true,
                      scrollDirection: Axis.vertical,
                      itemCount: approvalList?.length,
                      itemBuilder: (BuildContext context, int index) {
                        CustomerWF? customerWF = approvalList?[index];
                        return InkWell(
                          onTap: () async {
                            SharedPreferences prefs;
                            prefs = await SharedPreferences.getInstance();
                            prefs.setString("wf_id", customerWF.workflowId);
                            prefs.setString("current_lo", customerWF.loanOfficer);
          
                            if (customerWF.status == "RTO") {
                              print("RTO clicked");
                              Navigator.of(context).pushNamed("/rto/customer");
                            } else {
                              Navigator.of(context).pushNamed("/approve/customer");
                            }
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 10),
                            child: ListTile(
                              tileColor: customerWF?.status == "APPROVED"
                                  ? Colors.green.shade50
                                  : customerWF?.status == "DECLINED"
                                      ? Colors.red.shade50
                                      : Colors.white,
                              leading: const Icon(
                                Icons.person,
                                size: 45,
                              ),
                              trailing: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    " ${customerWF!.status}",
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                ],
                              ),
                              title: Text(
                                  "${splitString(customerWF.title)} ${customerWF.firstName} ${customerWF.lastName}"),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 8),
                                    child: Text(customerWF.buName),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Text("Id: ${customerWF.nationalId}"),
                                    ],
                                  ),
                                ],
                              ),
                              visualDensity:
                                  const VisualDensity(horizontal: -4, vertical: -4),
                              dense: false,
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 3, horizontal: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                                side: const BorderSide(
                                  color: Color.fromRGBO(0, 0, 235, 0.11),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                ): Center(child:Text("No pending approvals")),
          
          ),
        ));
  }
}
