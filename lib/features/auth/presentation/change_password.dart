import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

import '../../../core/themes/app_theme.dart';
import '../../../helpers/build_input_decoration.dart';
import '../../../helpers/custom_flat_button.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({Key? key}) : super(key: key);

  @override
  _ChangePasswordScreenState createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormBuilderState>();

  bool isloading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: Text(
            "Create new password",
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
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 10,
            ),
            FormBuilder(
              key: _formKey,
              child: Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 8),
                          child: Text(
                            "Current password ",
                            textAlign: TextAlign.start,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(bottom: 3),
                          child: Text(
                            "*",
                            style: TextStyle(color: Colors.red),
                            textAlign: TextAlign.start,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 4),
                    FormBuilderTextField(
                    cursorColor: Colors.black,
                      name: 'current_password',
                      decoration: buildInputDecoration(context,
                          prefixIcon: const Icon(
                            Icons.lock_outline,
                            color: AppTheme.iconColor,
                          ),
                          inputLabel: "",
                          inputHint: '',
                          backgroundColor:
                              const Color.fromRGBO(253, 253, 255, 1),
                          borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
                          isPassword: true),
                      validator: FormBuilderValidators.compose([
                        FormBuilderValidators.required(
                            errorText: "Please enter your current password"),
                      ]),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    const Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 8),
                          child: Text(
                            "New password ",
                            textAlign: TextAlign.start,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(bottom: 3),
                          child: Text(
                            "*",
                            style: TextStyle(color: Colors.red),
                            textAlign: TextAlign.start,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 4),
                    FormBuilderTextField(
                    cursorColor: Colors.black,
                      name: 'password',
                      decoration: buildInputDecoration(context,
                          prefixIcon: const Icon(
                            Icons.lock_outline,
                            color: AppTheme.iconColor,
                          ),
                          inputLabel: "",
                          inputHint: '',
                          backgroundColor:
                              const Color.fromRGBO(253, 253, 255, 1),
                          borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
                          isPassword: true),
                      validator: FormBuilderValidators.compose([
                        FormBuilderValidators.required(
                            errorText: "Please enter your new password"),
                      ]),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    const Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 8),
                          child: Text(
                            "Confirm password ",
                            textAlign: TextAlign.start,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(bottom: 3),
                          child: Text(
                            "*",
                            style: TextStyle(color: Colors.red),
                            textAlign: TextAlign.start,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 4),
                    FormBuilderTextField(
                    cursorColor: Colors.black,
                      name: 'confirm_password',
                      decoration: buildInputDecoration(context,
                          prefixIcon: const Icon(
                            Icons.lock_outline,
                            color: AppTheme.iconColor,
                          ),
                          inputLabel: "",
                          inputHint: '',
                          backgroundColor:
                              const Color.fromRGBO(253, 253, 255, 1),
                          borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
                          isPassword: true),
                      validator: FormBuilderValidators.compose([
                        FormBuilderValidators.required(
                            errorText: "Please reenter your password"),
                        (value) {
                          if (value !=
                              _formKey.currentState!.value['password']) {
                            return "Passwords do not match";
                          }
                          return null;
                        },
                      ]),
                    ),
                    Expanded(child: Container()),
                    // Spacer(),
                    Row(
                      children: [
                        Expanded(
                          child: CustomFlatButton(
                              onPressed: () async {
                                if (_formKey.currentState != null) {
                                  _formKey.currentState!.save();
                                  if (_formKey.currentState!.validate()) {
                                    setState(() {
                                      isloading = true;
                                    });
                                  }
                                }
                              },
                              color: AppTheme.buttonColor,
                              text: "Change password",
                              fontSize: 14,
                              icon: isloading
                                  ? const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 3.0,
                                      ),
                                    )
                                  : Container()),
                        ),
                      ],
                    ),
                    Expanded(
                      flex: 2,
                      child: Container(),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
