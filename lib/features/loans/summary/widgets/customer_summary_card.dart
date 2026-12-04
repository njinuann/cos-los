import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nawiriapp/core/constants/Constants.dart';
import 'package:nawiriapp/features/customer/presentation/search_customer.dart';
import 'package:nawiriapp/features/customer/providers/CustomerProvider.dart';
import 'package:nawiriapp/features/loans/application/provider/application_provider.dart';
import 'package:nawiriapp/features/loans/summary/models/summary_card.dart';
import 'package:nawiriapp/features/loans/summary/models/summary_row.dart';
import 'package:nawiriapp/features/loans/summary/widgets/customer_conf_dialog.dart';
import 'package:nawiriapp/features/products/provider/product_provider.dart';
import 'package:nawiriapp/features/stepper/loan_journey.dart';
import 'package:nawiriapp/screens/main/customer_control/filter_customer.dart';
import 'package:provider/provider.dart';

class CustomerSummaryCard extends StatelessWidget {
  final LoanJourney journey;
  CustomerSummaryCard({required this.journey});

  @override
  Widget build(BuildContext context) {

    final customer =
        context.watch<ApplicationProvider>().application!.customer;

    return SummaryCard(
      title: "Customer Information",
      icon: Icons.person,
      trailing: IconButton(
        icon: const Icon(Icons.edit),
        tooltip: "Change Customer",
        onPressed: () async {
          final confirmed = await CustomerConfDialog.show(context);
          if (!confirmed) return;

          Navigator.pushReplacement(context,
            MaterialPageRoute(
              builder: (_) => SearchCustomerModal(journey: journey),
            ),).then((_) =>
          {
            /* clear providers */
            context.read<CustomerProvider>().clearSelection(),
            context.read<ApplicationProvider>().clearSelection(),
            context.read<ProductProvider>().clearSelection(),
         });
        },
      ),
      children: [

        SummaryRow("Customer Name", customer!.customerName),

        SummaryRow("National ID", customer!.idNumber),

        SummaryRow("Phone", customer!.mobileNumber),

        SummaryRow("Customer Number", customer!.customerNo),

      ],
    );
  }

}