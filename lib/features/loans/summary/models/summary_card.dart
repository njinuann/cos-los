import 'package:flutter/material.dart';

class SummaryCard extends StatelessWidget {

  final String title;
  final IconData icon;
  final Widget? trailing;
  final List<Widget> children;

  const SummaryCard({
    this.trailing,
    required this.title,
    required this.icon,
    required this.children,

  });

  @override
  Widget build(BuildContext context) {

    return Card(

      elevation: 2,

      child: Padding(

        padding: const EdgeInsets.all(16),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Row(

              children: [
                Icon(icon),

                SizedBox(width: 8),

                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                if (trailing != null) trailing!,

              ],
            ),

            Divider(),

            ...children,

          ],
        ),
      ),
    );

  }

}