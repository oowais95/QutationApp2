import 'package:flutter/material.dart';


/**
 * 
 * 
 *  TODO 
 *  NEED TO ADD A REMOVE ITEM BUTTON
 *  NEED TO ADD SHARE ON HWATSAPP/EXPORT AS PDF OPTION
 *  NEED TO ADD SAVE QUOATATION OPTION
 *  NEED TO IMPROVE UI
 * 
 * new branch changes
 * 
 */





class QuotationPage extends StatefulWidget {
  @override
  _QuotationPageState createState() => _QuotationPageState();
}

class _QuotationPageState extends State<QuotationPage> {
  List<Map<String, dynamic>> items = [
    {"item": "", "qty": 0, "rate": 0.0, "total": 0.0},
  ];

  double get grandTotal =>
      items.fold(0, (sum, item) => sum + (item["total"] ?? 0));

  void addRow() {
    setState(() {
      items.add({"item": "", "qty": 0, "rate": 0.0, "total": 0.0});
    });
  }

  void deleteRow(int index) {
    setState(() {
      items.removeAt(index);
    });
  }

  void updateTotal(int index) {
    setState(() {
      final qty = items[index]["qty"] ?? 0;
      final rate = items[index]["rate"] ?? 0.0;
      items[index]["total"] = qty * rate;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lavish Quotation Calculator")),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // Headers row
            Container(
              padding: EdgeInsets.symmetric(vertical: 8),
              color: Colors.grey[300],
              child: Row(
                children: const [
                  Expanded(flex: 2, child: Text("Item", style: TextStyle(fontWeight: FontWeight.bold))),
                  Expanded(child: Text("Qty", style: TextStyle(fontWeight: FontWeight.bold))),
                  Expanded(child: Text("Rate", style: TextStyle(fontWeight: FontWeight.bold))),
                  Expanded(child: Text("Total", style: TextStyle(fontWeight: FontWeight.bold))),
                  SizedBox(width: 40), // for delete icon spacing
                ],
              ),
            ),
            const SizedBox(height: 4),
            // Dynamic item list
            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        // Item Name
                        Expanded(
                          flex: 2,
                          child: TextField(
                            decoration: const InputDecoration(
                              hintText: "Item name",
                              contentPadding: EdgeInsets.all(8),
                              border: InputBorder.none,
                            ),
                            onChanged: (val) {
                              items[index]["item"] = val;
                            },
                          ),
                        ),
                        // Quantity
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              hintText: "Qty",
                              contentPadding: EdgeInsets.all(8),
                              border: InputBorder.none,
                            ),
                            onChanged: (val) {
                              items[index]["qty"] = int.tryParse(val) ?? 0;
                              updateTotal(index);
                            },
                          ),
                        ),
                        // Rate
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              hintText: "Rate",
                              contentPadding: EdgeInsets.all(8),
                              border: InputBorder.none,
                            ),
                            onChanged: (val) {
                              items[index]["rate"] = double.tryParse(val) ?? 0.0;
                              updateTotal(index);
                            },
                          ),
                        ),
                        // Total
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            alignment: Alignment.centerRight,
                            child: Text(
                              items[index]["total"].toStringAsFixed(0),
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        // Delete button
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.redAccent),
                          onPressed: () {
                            deleteRow(index);
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Grand Total row
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Text(
                    "Grand Total: ",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    grandTotal.toStringAsFixed(0),
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.green[700],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // Add item button
            ElevatedButton.icon(
              onPressed: addRow,
              icon: const Icon(Icons.add),
              label: const Text("Add Item"),
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: QuotationPage(),
    debugShowCheckedModeBanner: false,
  ));
}