import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final Map<String, dynamic> result;

  ResultPage({required this.result});

  @override
  Widget build(BuildContext context) {
    final message = result['message'] as String;
    final tableData = result['table_data'] as Map<String, dynamic>;
    final columns = List<String>.from(tableData['columns']);
    final row = List<dynamic>.from(tableData['rows']);  // Assuming rows contain a single row

    return Scaffold(
      appBar: AppBar(
        title: Text('Result'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: row.length,
                itemBuilder: (context, index) {
                  if (index >= columns.length) {
                    return Container();  // Prevent out of range errors
                  }
                  return Card(
                    elevation: 4.0,
                    margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 5.0),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 5.0),
                            child: Row(
                              children: [
                                Text(
                                  '${columns[index]}: ',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Expanded(
                                  child: Text(
                                    row[index].toString(),
                                    style: TextStyle(color: Colors.grey[700]),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
