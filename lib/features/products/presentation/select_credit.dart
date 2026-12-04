
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nawiriapp/core/constants/Constants.dart';
import 'package:nawiriapp/features/customer/providers/CustomerProvider.dart';
import 'package:nawiriapp/features/home_page.dart';
import 'package:nawiriapp/features/loans/application/models/dropdown_option.dart';
import 'package:nawiriapp/features/loans/application/provider/application_provider.dart';
import 'package:nawiriapp/features/loans/simulation/provider/simulation_provider.dart';
import 'package:nawiriapp/features/products/presentation/select_product.dart';
import 'package:nawiriapp/features/products/provider/product_provider.dart';
import 'package:nawiriapp/features/stepper/loan_journey.dart';
import 'package:nawiriapp/features/stepper/loan_stepper.dart';
import 'package:nawiriapp/features/stepper/loan_steps.dart';
import 'package:provider/provider.dart';

import '../../../../core/components/custom_button.dart';
import '../../../../core/themes/app_theme.dart';

class SelectCredit extends StatefulWidget {
  final LoanJourney journey;

  SelectCredit({super.key,required this.journey});

  @override
  State<SelectCredit> createState() => _SelectCreditState();
}

class _SelectCreditState extends State<SelectCredit> {

  String? selectedCreditId;
  DropdownOption? selectedCreditType;

  void _handleBack() {
    Navigator.pop(context);
  }

   void _handleContinue() {
     final selectedCustomer = context.read<CustomerProvider>().selectedCustomer;

     final provider = context.read<ApplicationProvider>();
     provider.application.creditType = selectedCreditType;

    if (selectedCustomer == null) {
      return;
    }

       Navigator.push(
         context,
         PageRouteBuilder(
           pageBuilder: (_, animation, __) => SelectProduct(journey: widget.journey),
           transitionsBuilder: (_, animation, __, child) {
             return FadeTransition(
               opacity: animation,
               child: child,
             );
           },
         ),
       );
   }

  String _getTitle() {
    return "SELECT CREDIT TYPE";
  }

  String _getSubtitle() {
    return "Select a specific credit type";
  }

  bool _shouldShowButton() {
      return selectedCreditId != null;
  }

  String _getButtonLabel() {
    return "Proceed";
  }

  Future<void> fetchLoanProducts() async {
    final productProvider = context.read<ProductProvider>();
    final applicationProvider = context.read<ApplicationProvider>();

    if(productProvider.loanProducts.isEmpty) {
      await productProvider.loadLoanProducts();
    }
    if(applicationProvider.dropdowns == null) {
      await applicationProvider.queryInitialData();
    }
  }

  @override
  void initState() {
    super.initState();
    fetchLoanProducts();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<ApplicationProvider>().clearSelection();
    });
  }

  @override
  Widget build(BuildContext context) {
    final creditTypes = context.read<ApplicationProvider>().dropdowns!.creditTypes;

    return Scaffold(
        appBar: AppBar(
          backgroundColor: AppTheme.primaryColor,
          elevation: 0,
          title: Text(
            "Credit Type selection",
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w500,
                color: AppTheme.wvWhite,
                fontSize: 18),
            textAlign: TextAlign.start,
          ),
          leading: IconButton(
            onPressed: () =>_handleBack(),
            icon: const Icon(Icons.arrow_back_sharp),color: AppTheme.wvWhite,
          ),
          systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarColor: AppTheme.primaryColor,
            statusBarIconBrightness: Brightness.dark,
          ),
        ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),
            LoanStepper(journey:widget.journey,currentStep: LoanStep.creditType),
            const SizedBox(height: 10),
            Expanded(child: SingleChildScrollView(
              padding: EdgeInsets.only(bottom: 50),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.width * 0.05,
                  vertical: MediaQuery.of(context).size.height * 0.03,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    SizedBox(
                      width: MediaQuery.of(context).size.width * (0.7),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _getTitle(),
                            style: TextStyle(
                              color: AppTheme.black,
                              fontSize: MediaQuery.of(context).size.width * 0.06,
                              fontWeight: FontWeight.bold,
                              height: 2,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            _getSubtitle(),
                            style: TextStyle(
                              fontSize: MediaQuery.of(context).size.width * 0.045,
                              fontWeight: FontWeight.w400,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // In the build method, replace the cards grid section with:
                    LayoutBuilder(
                      builder: (context, constraints) {
                        return
                          //isWide ?
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 15,
                            mainAxisSpacing: 15,
                            childAspectRatio: 1.1,
                          ),
                          itemCount: creditTypes.length,
                          itemBuilder: (context, index) {
                            final item = creditTypes[index];
                            return LoanSelectableCard(
                              icon: Icons.help_outline,
                              title: item.description ?? 'Unknown 2',
                              description: item.description ?? 'No description available',
                              isSelected: selectedCreditId == item.id,
                              onTap: () {
                                setState(() {
                                  selectedCreditId = item.id;
                                  selectedCreditType = item;
                                });
                                context.read<ProductProvider>().filterLoanProducts(selectedCreditId!);
                              }
                            );
                          },
                        );
                        //     : Wrap(
                        //   spacing: 15,
                        //   runSpacing: 15,
                        //   children: creditTypes.map((item) {
                        //     // logger.d(showCustomerCategories);
                        //     return LoanSelectableCard(
                        //         icon: Icons.help_outline,
                        //         title: item.description ?? 'Unknown 2',
                        //         description: item.description ?? 'No description available',
                        //         isSelected: selectedCreditId == item.id,
                        //         onTap: () {
                        //           setState(() {
                        //             selectedCreditId = item.id;
                        //             selectedCreditType = item;
                        //           });
                        //           print("selectedCreditId $selectedCreditId");
                        //           context.read<ProductProvider>().filterLoanProducts(selectedCreditId!);
                        //         }
                        //     );
                        //   }).toList(),
                        // );
                      },
                    ),
                  ],
                ),
              ),
            ),
            ),
            // Bottom Button
            const SizedBox(height: 20),
              if (_shouldShowButton())
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: MediaQuery.of(context).size.width * 0.05,
                  ),
                  child: CustomButton(
                    label: _getButtonLabel(),
                    onPressed: _handleContinue,
                  ),
                ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
class LoanSelectableCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final bool isSelected;
  final VoidCallback onTap;

  const LoanSelectableCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // width: MediaQuery.of(context).size.width * (0.42),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.wvWhite,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppTheme.primaryColor : AppTheme.splashColor.withOpacity(0.3),
            width: 2,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 25, color: AppTheme.primaryColor),
            SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: AppTheme.black,
              ),
            ),
            SizedBox(height: 5),
            Text(
              description,
              style: TextStyle(
                fontSize: 10,
                color: AppTheme.black.withOpacity(0.7),
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
