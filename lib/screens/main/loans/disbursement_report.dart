import 'dart:async';
import 'dart:io';

import 'package:nawiriapp/core/models/disbursement_item.dart';
import 'package:nawiriapp/core/utils/utils.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_datagrid_export/export.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

import '../../../core/themes/app_theme.dart';


class DisbursementReportScreen extends StatefulWidget {
  String searchDate;
  DisbursementReportScreen(this.searchDate,{super.key});

  @override
  State<DisbursementReportScreen> createState() => _DisbursementReportScreenState();
}


class _DisbursementReportScreenState extends State<DisbursementReportScreen> {
  final GlobalKey<SfDataGridState> _key = GlobalKey<SfDataGridState>();

  List<DisbursementItem>? disbursementList;

  late DisbursementListSource disbursementListSource;
  late Timer _inactivityTimer;
  void _startInactivityTimer() {
    _inactivityTimer = Timer(Duration(minutes: 2), () {
      Navigator.of(context)
          .pushNamedAndRemoveUntil("/login", (route) => false);
    });
  }
  void _resetInactivityTimer() {
    _inactivityTimer.cancel();
    _startInactivityTimer();
  }

  @override
  void initState() {
    super.initState();

    fetchDisbursementReport(widget.searchDate).then((value){
      setState(() {
        disbursementList = value.reversed.toList();
        disbursementListSource = DisbursementListSource(list: disbursementList!);
      });
    });

    _startInactivityTimer();

  }

  Future<void> exportDataGridToPdf(GlobalKey<SfDataGridState> key) async {
    final PdfDocument? document =
    key.currentState?.exportToPdfDocument();

    final List<int> bytes = document!.save() as List<int>;
    File('DataGrid.pdf').writeAsBytes(bytes).then((value) {
      print("Saved file");
    });
    document.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: Text(
            "Disbursement Report",
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w500,
                color: const Color.fromRGBO(0, 82, 180, 1),
                fontSize: 15),
            textAlign: TextAlign.start,
          ),
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.arrow_back_sharp,
                  color: AppTheme.buttonColor)),
          actions: [
            Padding(
              padding: const EdgeInsets.only(top: 15.0, right: 10.0),
              child: Text(
                widget.searchDate,
                style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black54),
              ),
            ),
          ],
          systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarColor: Colors.white,
            statusBarIconBrightness: Brightness.dark,
          )),
      body: disbursementList != null ?
      disbursementList!.length > 0 ?
      GestureDetector(
        onTap: () {
          _resetInactivityTimer();
        },
        child: Column(
          children: <Widget>[
            // Container(
            //   margin: const EdgeInsets.all(12.0),
            //   child: Row(
            //     children: <Widget>[
            //
            //       SizedBox(
            //         height: 40.0,
            //         width: 150.0,
            //         child: MaterialButton(
            //             color: Colors.blue,
            //             child: const Center(
            //                 child: Text(
            //                   'Export to PDF',
            //                   style: TextStyle(color: Colors.white),
            //                 )),
            //             onPressed:()=> exportDataGridToPdf(_key)),
            //       ),
            //     ],
            //   ),
            // ),
        
        
        
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
              child: Expanded(
                child: SfDataGrid(
                  source: disbursementListSource,
                  key: _key,
                  shrinkWrapRows: true,
                  shrinkWrapColumns: false,
                  allowSorting: true,
        
                  gridLinesVisibility: GridLinesVisibility.horizontal,
                  // columnWidthMode: ColumnWidthMode.fill,
                  // allowFiltering: true,
                  selectionMode: SelectionMode.single,
                  rowsPerPage: 2,
                  columns: <GridColumn>[
                    GridColumn(
                        columnName: 'Name',
                        columnWidthMode: ColumnWidthMode.fill,
                        label: Container(
                            padding: const EdgeInsets.all(16.0),
                            // alignment: Alignment.centerRight,
                            child: const Text(
                              'Name',
                            ))),
                    GridColumn(
                        columnName: 'CustomerNo',
        
                        columnWidthMode: ColumnWidthMode.fill,
                        label: Container(
                            padding: const EdgeInsets.all(8.0),
                            alignment: Alignment.centerLeft,
                            child: const Text('Customer Number'))),
                    GridColumn(
                        columnName: 'Amount',
                        label: Container(
                            padding: const EdgeInsets.all(8.0),
                            alignment: Alignment.center,
                            child: const Text(
                              'Amount',
                              overflow: TextOverflow.ellipsis,
                            ))),
                    GridColumn(
                        columnName: 'LO',
                        label: Container(
                            padding: const EdgeInsets.all(8.0),
                            alignment: Alignment.center,
                            child: const Text('LO'))),
                    GridColumn(
                        columnName: 'Time',
                        label: Container(
                            padding: const EdgeInsets.all(8.0),
                            alignment: Alignment.center,
                            child: const Text('Time'))),
        
        
        
                  ],
                ),
              ),
            )
          ],
        ),
      ) 
          :
      GestureDetector(
        onTap: () {
          _resetInactivityTimer();
        },
        child: Center(
          child: Padding(
            padding:  EdgeInsets.symmetric(vertical: 100),
            child: Center(child:Text("Report not available.")),
          ),
        ),
      )
          : const Center(
        child: SizedBox(
          height: 30,
          width: 30,
          child: CircularProgressIndicator(
            color: AppTheme.primaryColor,
            strokeWidth: 2.0,
          ),
        ),
      )
    );
  }
}

class DisbursementListSource extends DataGridSource {
  var formatter = NumberFormat('#,###,000');

  DisbursementListSource({required List<DisbursementItem> list}) {
    _items = list
        .map<DataGridRow>((e) => DataGridRow(cells: [
      DataGridCell<String>(columnName: 'name', value: e.name),
      DataGridCell<String>(columnName: 'customerNo', value: e.customerNo),
      DataGridCell<String>(columnName: 'amount', value: formatter.format(int.parse(e.amount))),
      DataGridCell<String>(columnName: 'lo', value: e.loanOfficer),
      DataGridCell<String>(columnName: 'time', value:  " ${DateTime.parse(e.dateTime).hour}:${DateTime.parse(e.dateTime).minute.toString().padLeft(2,'0')}"),

    ]))
        .toList();
  }

  List<DataGridRow>  _items = [];

  @override
  List<DataGridRow> get rows =>  _items;

  @override
  DataGridRowAdapter? buildRow(DataGridRow row) {
    return DataGridRowAdapter(
        cells: row.getCells().map<Widget>((dataGridCell) {
          return Container(
            alignment: Alignment.bottomLeft,
            // alignment: (dataGridCell.columnName == 'name' || dataGridCell.columnName == 'term')
            //     ? Alignment.centerRight
            //     : Alignment.centerLeft,
            padding: EdgeInsets.all(16.0),
            child: Text(dataGridCell.value.toString()),
          );
        }).toList());
  }
}
