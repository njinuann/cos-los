import 'package:flutter/material.dart';
import 'package:nawiriapp/features/loans/application/provider/application_provider.dart';
import 'package:nawiriapp/features/loans/summary/models/summary_card.dart';
import 'package:provider/provider.dart';

class DocumentSummaryCard extends StatelessWidget {

  @override
  Widget build(BuildContext context) {


    final documents =
        context.watch<ApplicationProvider>().application!.loanDocuments ?? [];

    return SummaryCard(

      title: "Documents",

      icon: Icons.description,

      children: documents!
          .map(
            (e) => ListTile(

          leading: Icon(Icons.insert_drive_file),

          title: Text(e.documentDescription),

        ),
      )
          .toList(),

    );

  }

}