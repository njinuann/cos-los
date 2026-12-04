import 'dart:async';

import 'package:nawiriapp/core/utils/utils.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

import '../../../core/constants/Constants.dart';
import '../../../features/customer/models/customer.dart';
import '../../../core/models/loan_application_params.dart';
import '../../../core/models/search_customer.dart';
import '../../../core/themes/app_theme.dart';
import '../../../helpers/build_input_decoration.dart';
import '../../../features/loans/enquiry/presentation/loan_enquiry.dart';
import '../loans/loan_repayment.dart';

class CustomerDetailsScreen extends StatefulWidget {
  Search searchParams;
  CustomerDetailsScreen(this.searchParams,{super.key});

  @override
  State<CustomerDetailsScreen> createState() => _CustomerDetailsScreenState();
}

class _CustomerDetailsScreenState extends State<CustomerDetailsScreen> {

  String filter = '';

  // List<Customer> get filteredItems {
  //   return widget.searchParams.customers.where((item) => item.name.toLowerCase().contains(filter.toLowerCase())).toList();
  // }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: Text(
            "Search customer by name",
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w500,
                color: const Color.fromRGBO(0, 82, 180, 1),
                fontSize: 18),
            textAlign: TextAlign.start,
          ),
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.arrow_back_sharp,
                  color: AppTheme.buttonColor)),
          systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarColor: Colors.white,
            statusBarIconBrightness: Brightness.dark,
          )),
      body: GestureDetector(
        child: Padding(
          padding: kIsWeb
              ? EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.width * 0.13)
              : const EdgeInsets.all(10.0),
          child: Column(
            children: [
        
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 8),
                          child: Text(
                            "Customer name ",
                            textAlign: TextAlign.start,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(bottom: 3),
                          child: Text(
                            "",
                            style: TextStyle(color: Colors.red),
                            textAlign: TextAlign.start,
                          ),
                        ),
                      ],
                    ),
        
                    const SizedBox(height: 4),
                    TextField(
                      autofocus: true,
                      decoration: buildInputDecoration(context,
                          inputLabel: "",
                          inputHint: '',
                          inputHintColor: Colors.grey,
                          backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
                          borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
                          ),
        
                      onChanged: (value) {
                        setState(() {
                          filter = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
        
              // Expanded(
              //   child: ListView.builder(
              //     shrinkWrap: true,
              //     scrollDirection: Axis.vertical,
              //     itemCount: filteredItems.length,
              //     itemBuilder: (BuildContext context, int index) => Padding(
              //       padding: const EdgeInsets.all(10.0),
              //       child: Column(
              //         mainAxisSize: MainAxisSize.min,
              //         children: [
              //           InkWell(
              //             onTap: () {
              //
              //               showModalBottomSheet(
              //                 isScrollControlled: true,
              //                 isDismissible: false,
              //                 showDragHandle: true,
              //                 enableDrag: false,
              //                 anchorPoint: const Offset(100, 100),
              //                 context: context,
              //                 shape: const RoundedRectangleBorder(
              //                   borderRadius: BorderRadius.only(
              //                     topLeft: Radius.circular(20.0),
              //                     topRight: Radius.circular(20.0),
              //                   ),
              //                 ),
              //                 builder: (BuildContext context) {
              //                   return SingleChildScrollView(
              //                     child: Padding(
              //                       padding: EdgeInsets.only(
              //                         bottom: MediaQuery.of(context).viewInsets.bottom,
              //                       ),
              //                       child: Container(
              //                         padding: kIsWeb
              //                             ? EdgeInsets.symmetric(
              //                             horizontal: MediaQuery.of(context).size.width * 0.05,
              //                             vertical: 0
              //                         ) : const EdgeInsets.all(20.0),
              //                         child: FormBuilder(
              //                           child: Column(
              //                             mainAxisAlignment: MainAxisAlignment.start,
              //                             crossAxisAlignment: CrossAxisAlignment.start,
              //                             children: [
              //
              //                               const SizedBox(
              //                                 height: 10,
              //                               ),
              //                               Text(
              //                                 "Customer Details",
              //                                 style: Theme.of(context).textTheme.headlineSmall,
              //                                 textAlign: TextAlign.start,
              //                               ),
              //                               const SizedBox(
              //                                 height: 20,
              //                               ),
              //                               const Row(
              //                                 mainAxisSize: MainAxisSize.min,
              //                                 children: [
              //                                   Padding(
              //                                     padding: EdgeInsets.only(left: 8),
              //                                     child: Text(
              //                                       "Customer Name ",
              //                                       textAlign: TextAlign.start,
              //                                     ),
              //                                   ),
              //
              //                                 ],
              //                               ),
              //
              //                               const SizedBox(height: 4),
              //                               FormBuilderTextField(
              //       cursorColor: Colors.black,
              //                                 name: 'name',
              //                                 initialValue: filteredItems[index].name,
              //                                 readOnly: true,
              //                                 textCapitalization: TextCapitalization.words,
              //                                 autovalidateMode: AutovalidateMode.onUserInteraction,
              //                                 decoration: buildInputDecoration(
              //                                   context,
              //                                   inputLabel: "",
              //                                   inputHint: '',
              //                                   backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
              //                                   borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
              //                                 ),
              //
              //                               ),
              //
              //                               const SizedBox(height: 10),
              //
              //                               //Phone number
              //                               const Row(
              //                                 children: [
              //                                   Padding(
              //                                     padding: EdgeInsets.only(left: 8),
              //                                     child: Text(
              //                                       "Customer Phone Number ",
              //                                       textAlign: TextAlign.start,
              //                                     ),
              //                                   ),
              //
              //                                 ],
              //                               ),
              //
              //                               const SizedBox(height: 4),
              //                               FormBuilderTextField(
              //       cursorColor: Colors.black,
              //                                 name: 'phone',
              //                                 initialValue: filteredItems[index].phoneNumber,
              //                                 readOnly: true,
              //                                 keyboardType: TextInputType.phone,
              //                                 autovalidateMode: AutovalidateMode.onUserInteraction,
              //                                 decoration: buildInputDecoration(context,
              //                                     inputLabel: "",
              //                                     inputHint: '',
              //                                     backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
              //                                     borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
              //                                     ),
              //                               ),
              //
              //                               const SizedBox(height: 10),
              //
              //                               //National Id
              //                               const Row(
              //                                 children: [
              //                                   Padding(
              //                                     padding: EdgeInsets.only(left: 8),
              //                                     child: Text(
              //                                       "Customer National Id ",
              //                                       textAlign: TextAlign.start,
              //                                     ),
              //                                   ),
              //
              //                                 ],
              //                               ),
              //
              //                               const SizedBox(height: 4),
              //                               FormBuilderTextField(
              //       cursorColor: Colors.black,
              //                                 name: 'national_id',
              //                                 initialValue: filteredItems[index].nationalId,
              //                                 readOnly: true,
              //                                 keyboardType: TextInputType.phone,
              //                                 autovalidateMode: AutovalidateMode.onUserInteraction,
              //                                 decoration: buildInputDecoration(context,
              //                                   inputLabel: "",
              //                                   inputHint: '',
              //                                   backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
              //                                   borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
              //                                 ),
              //                               ),
              //
              //                               const SizedBox(height: 10),
              //
              //
              //                               // Home address
              //                               const Row(
              //                                 children: [
              //                                   Padding(
              //                                     padding: EdgeInsets.only(left: 8),
              //                                     child: Text(
              //                                       "Home Address ",
              //                                       textAlign: TextAlign.start,
              //                                     ),
              //                                   ),
              //
              //                                 ],
              //                               ),
              //
              //                               const SizedBox(height: 4),
              //                               FormBuilderTextField(
              //       cursorColor: Colors.black,
              //                                 name: 'home',
              //                                 initialValue: filteredItems[index].homeAddress,
              //                                 readOnly: true,
              //                                 minLines: 1,
              //                                 maxLines: 5,
              //                                 textCapitalization: TextCapitalization.words,
              //                                 autovalidateMode: AutovalidateMode.onUserInteraction,
              //                                 keyboardType: TextInputType.emailAddress,
              //                                 decoration: buildInputDecoration(
              //                                   context,
              //                                   inputLabel: "",
              //                                   inputHint: '',
              //                                   backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
              //                                   borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
              //                                 ),
              //
              //                               ),
              //                               const SizedBox(height: 10),
              //
              //                               // Business address
              //                               const Row(
              //                                 children: [
              //                                   Padding(
              //                                     padding: EdgeInsets.only(left: 8),
              //                                     child: Text(
              //                                       "Business Address ",
              //                                       textAlign: TextAlign.start,
              //                                     ),
              //                                   ),
              //
              //                                 ],
              //                               ),
              //
              //                               const SizedBox(height: 4),
              //                               FormBuilderTextField(
              //       cursorColor: Colors.black,
              //                                 name: 'business',
              //                                 initialValue: filteredItems[index].businessAddress,
              //                                 readOnly: true,
              //                                 textCapitalization: TextCapitalization.words,
              //                                 autovalidateMode: AutovalidateMode.onUserInteraction,
              //                                 keyboardType: TextInputType.text,
              //                                 minLines: 1,
              //                                 maxLines: 5,
              //                                 decoration: buildInputDecoration(
              //                                   context,
              //                                   inputLabel: "",
              //                                   inputHint: '',
              //                                   backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
              //                                   borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
              //                                 ),
              //
              //                               ),
              //                               const SizedBox(height: 10),
              //
              //                               // Business Description
              //                               const Row(
              //                                 children: [
              //                                   Padding(
              //                                     padding: EdgeInsets.only(left: 8),
              //                                     child: Text(
              //                                       "Business Description ",
              //                                       textAlign: TextAlign.start,
              //                                     ),
              //                                   ),
              //
              //                                 ],
              //                               ),
              //
              //                               const SizedBox(height: 4),
              //                               FormBuilderTextField(
              //       cursorColor: Colors.black,
              //                                 name: 'business_desc',
              //                                 initialValue: filteredItems[index].businessDescription,
              //                                 readOnly: true,
              //                                 textCapitalization: TextCapitalization.words,
              //                                 autovalidateMode: AutovalidateMode.onUserInteraction,
              //                                 keyboardType: TextInputType.text,
              //                                 minLines: 1,
              //                                 maxLines: 5,
              //                                 decoration: buildInputDecoration(
              //                                   context,
              //                                   inputLabel: "",
              //                                   inputHint: '',
              //                                   backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
              //                                   borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
              //                                 ),
              //
              //                               ),
              //                               const SizedBox(height: 10),
              //
              //
              //                               // if((filteredItems[index].nextOfKins?? []).isNotEmpty)
              //                               //   Column(
              //                               //     crossAxisAlignment: CrossAxisAlignment.start,
              //                               //     children: [
              //                               //       Padding(
              //                               //         padding: EdgeInsets.only(left: 8),
              //                               //         child: Text(
              //                               //           "Next Of Kin",
              //                               //           textAlign: TextAlign.start,
              //                               //         ),
              //                               //       ),
              //                               //       ListView.builder(
              //                               //         shrinkWrap: true,
              //                               //         scrollDirection: Axis.vertical,
              //                               //         itemCount: filteredItems[index].nextOfKins?.length,
              //                               //         itemBuilder: (BuildContext context, int i) => Padding(
              //                               //           padding: const EdgeInsets.all(10.0),
              //                               //           child: ListTile(
              //                               //             leading: Text("${i.toInt() + 1}.", style: TextStyle(fontSize: 20),),
              //                               //             title: Text("${filteredItems[index].nextOfKins![i].firstName} ${filteredItems[index].nextOfKins![i].middleName} ${filteredItems[index].nextOfKins![i].lastName}"),
              //                               //             isThreeLine: true,
              //                               //             subtitle: Text(
              //                               //                 "Relationship: ${filteredItems[index].nextOfKins![i].relCode.split('~')[1]} \nPhone number: +254${filteredItems[index].nextOfKins![i].phoneNo}"),
              //                               //             visualDensity: const VisualDensity(
              //                               //                 horizontal: -4, vertical: -4),
              //                               //             dense: false,
              //                               //             contentPadding: const EdgeInsets.symmetric(
              //                               //                 vertical: 3, horizontal: 10),
              //                               //             shape: RoundedRectangleBorder(
              //                               //               borderRadius: BorderRadius.circular(8),
              //                               //               side: const BorderSide(
              //                               //                 color: Color.fromRGBO(0, 0, 235, 0.11),
              //                               //               ),
              //                               //             ),
              //                               //           ),
              //                               //         ),
              //                               //       )
              //                               //     ],
              //                               //   ),
              //
              //
              //                               const SizedBox(height: 70,),
              //                             ],
              //                           ),
              //                         ),
              //                       ),
              //                     ),
              //                   );
              //                 },
              //               );
              //             },
              //             child: ListTile(
              //               leading: const Icon(
              //                 Icons.account_circle_outlined,
              //                 size: 45,
              //               ),
              //               title: Text(filteredItems[index].name),
              //               isThreeLine: true,
              //               subtitle: Text(
              //                   "Id number: ${filteredItems[index].nationalId} \nPhone number: ${filteredItems[index].phoneNumber}"),
              //               visualDensity: const VisualDensity(
              //                   horizontal: -4, vertical: -4),
              //               dense: false,
              //               contentPadding: const EdgeInsets.symmetric(
              //                   vertical: 3, horizontal: 10),
              //               shape: RoundedRectangleBorder(
              //                 borderRadius: BorderRadius.circular(8),
              //                 side: const BorderSide(
              //                   color: Color.fromRGBO(0, 0, 235, 0.11),
              //                 ),
              //               ),
              //             ),
              //           ),
              //         ],
              //       ),
              //     ),
              //   ),
              // )
            ],
          ),
        ),
      ),
    );
  }
}
