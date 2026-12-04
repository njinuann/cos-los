import 'package:flutter/material.dart';
import 'package:nawiriapp/features/loans/application/provider/application_provider.dart';
import 'package:nawiriapp/features/loans/collateral/presentation/collateral_info.dart';
import 'package:nawiriapp/features/loans/summary/models/summary_card.dart';
import 'package:nawiriapp/features/stepper/loan_journey.dart';
import 'package:provider/provider.dart';

class CollateralSummaryCard extends StatelessWidget {
  final LoanJourney journey;

  CollateralSummaryCard({required this.journey});
  String get currencySymbol => "KES ";

  @override
  Widget build(BuildContext context) {

    final collateral =
        context.watch<ApplicationProvider>().application!.collateral;

    print("Collateral data: "+collateral.toString());

    return SummaryCard(

      title: "Collateral",
      icon: Icons.security,
      trailing: IconButton(
        icon: const Icon(Icons.edit),
        tooltip: "Edit Collateral",
        onPressed: () async {
          final confirmed = true;
          if (!confirmed) return;

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => CollateralInfoPage(journey: journey),
            ),
          );
        },
      ),
      children: collateral
          !.map(
            (e) => Card(
                child: ListTile(
            title: Text(e.collateralCategoryOption?.description ?? '-'),
            subtitle: Text(e.collateralRef),
            trailing: Text(currencySymbol+" "+e.marketValue),
          ),
        ),
      )
          .toList(),
    );

  }

}