import 'package:flutter/material.dart';
import 'package:nawiriapp/features/loans/application/provider/application_provider.dart';
import 'package:nawiriapp/features/loans/summary/models/summary_card.dart';
import 'package:nawiriapp/features/loans/summary/models/summary_row.dart';
import 'package:nawiriapp/features/loans/summary/widgets/customer_conf_dialog.dart';
import 'package:nawiriapp/features/loans/summary/widgets/loan_details_conf_dialog.dart';
import 'package:nawiriapp/features/products/presentation/select_credit.dart';
import 'package:nawiriapp/features/products/provider/product_provider.dart';
import 'package:nawiriapp/features/stepper/loan_journey.dart';
import 'package:provider/provider.dart';

class LoanSummaryCard extends StatelessWidget {

  final LoanJourney journey;
  LoanSummaryCard({required this.journey});

  String get currencySymbol => "KES ";

  @override
  Widget build(BuildContext context) {

    final application = context.watch<ApplicationProvider>().application!;

    String getTermDescription(String? code) {
      switch (code) {
        case "D":
          return "Days";
        case "W":
          return "Weeks";
        case "M":
          return "Month(s)";
        case "Y":
          return "Years";
        default:
          return code ?? "";
      }
    }

    return SummaryCard(
      title: "Loan Details",
      icon: Icons.account_balance,
      trailing: IconButton(
        icon: const Icon(Icons.edit),
        tooltip: "Change Loan Details",
        onPressed: () async {
          final confirmed = await LoanDetailsDialog.show(context);
          if (!confirmed) return;

          Navigator.pushReplacement(context,
            MaterialPageRoute(
              builder: (_) => SelectCredit(journey: journey),
            ),).then((_) =>
          {
            /* clear providers */
            context.read<ApplicationProvider>().clearSelection(),
            context.read<ProductProvider>().clearSelection(),
          });
        }
    ), children: [
          SummaryRow("Product", application.loanProduct!.productDescription),

          SummaryRow("Credit Type", application.creditType!.description),

          SummaryRow("Amount",currencySymbol +" "+ application.amount!.toStringAsFixed(2) ?? "0.00"),

          SummaryRow("Purpose", application.purposeOfCredit!.description),

          SummaryRow("Term", "${application.termValue} ${getTermDescription(application.termCode)}",),
          ],
    );
  }
}