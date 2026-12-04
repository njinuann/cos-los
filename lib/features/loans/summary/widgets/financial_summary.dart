import 'package:flutter/material.dart';
import 'package:nawiriapp/features/loans/application/provider/application_provider.dart';
import 'package:nawiriapp/features/loans/summary/models/summary_card.dart';
import 'package:nawiriapp/features/loans/summary/models/summary_row.dart';
import 'package:provider/provider.dart';

class FinancialSummaryCard extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    final application =
    context.watch<ApplicationProvider>().application!;

    return SummaryCard(

      title: "Financial Summary",

      icon: Icons.calculate,

      children: [

        SummaryRow(
          "Applied Amount",
          (application!.amount?.toStringAsFixed(2) ?? "0.00"),
        ),
      ],

    );

  }

}