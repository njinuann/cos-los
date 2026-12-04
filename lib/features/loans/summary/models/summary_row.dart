import 'package:flutter/cupertino.dart';

class SummaryRow extends StatelessWidget {

  final String label;

  final String value;

  const SummaryRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {

    return Padding(

      padding: const EdgeInsets.symmetric(vertical: 6),

      child: Row(

        mainAxisAlignment: MainAxisAlignment.start,

        children: [

          Text(label),
          const SizedBox(width: 16),

          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),

    );

  }

}