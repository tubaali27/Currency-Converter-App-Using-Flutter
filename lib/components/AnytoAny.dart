import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fyp/functions/fetchrates.dart';

class AnytoAny extends StatefulWidget {
  final rates;
  final Map currencies;
  const AnytoAny({Key? key, required this.rates, required this.currencies})
      : super(key: key);
  @override
  State<AnytoAny> createState() => _AnytoAnyState();
}

class _AnytoAnyState extends State<AnytoAny> {
  TextEditingController amountController = TextEditingController();
  String dropdownValue1 = 'PKR';
  String dropdownValue2 = 'AUD';
  String answer = 'converted currency will be shown here';
  @override
  Widget build(BuildContext context) {
    var w = MediaQuery.of(context).size.width;
    return Card(
      color: Colors.grey,
      child: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              alignment: Alignment.center,
              child: const Text(
                'Convert Any Currency',
                textAlign: TextAlign.right,
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            TextFormField(
              key: const Key('usd'),
              controller: amountController,
              cursorColor: Colors.white,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: 'Enter Amount',
                hintStyle: TextStyle(color: Colors.white),
              ), // InputDecoration
              keyboardType: TextInputType.number,
            ), // TextFormField
            const SizedBox(
              height: 10,
            ),
            Row(
              children: [
                Expanded(
                  child: DropdownButton<String>(
                    dropdownColor: Colors.grey.shade800,
                    value: dropdownValue1,
                    style: const TextStyle(color: Colors.white),
                    icon: const Icon(
                      Icons.arrow_drop_down_circle_rounded,
                      color: Colors.white,
                    ),
                    iconSize: 20,
                    elevation: 16,
                    isExpanded: true,
                    underline: Container(
                      height: 2,
                      color: Colors.grey.shade700,
                    ),
                    onChanged: (String? newvalue) {
                      setState(() {
                        dropdownValue1 = newvalue!;
                      });
                    },
                    items: widget.currencies.keys
                        .toSet()
                        .toList()
                        .map<DropdownMenuItem<String>>((value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value,
                        style: TextStyle(color: Colors.white),),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  child: const Text('To',
                  style: TextStyle(color: Colors.white))),

                  Expanded(
                  child: DropdownButton<String>(
                    dropdownColor: Colors.grey.shade800,
                    value: dropdownValue2,
                    style: const TextStyle(color: Colors.white),
                    icon: const Icon(
                      Icons.arrow_drop_down_circle_rounded,
                      color: Colors.white,
                    ),
                    iconSize: 20,
                    elevation: 16,
                    isExpanded: true,
                    underline: Container(
                      height: 2,
                      color: Colors.grey.shade700,
                    ),
                   onChanged: (String? newvalue) {
                      setState(() {
                        dropdownValue2 = newvalue!;
                      });
                   },
                   items: widget.currencies.keys
                        .toSet()
                        .toList()
                        .map<DropdownMenuItem<String>>((value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value,
                        style: TextStyle(color: Colors.white),),
                      );
                    }).toList(),
                  ),
                  ),
              ]
            ),
              const SizedBox(
                  height: 20,
                ),
                Container(

                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        answer = amountController.text +
                            '  ' +
                            dropdownValue1 + 
                            '  =  ' +
                            convertany(widget.rates, amountController.text,
                                dropdownValue1, dropdownValue2)+
                                '  '+ dropdownValue2;
                      });
                    },
                    child: const Text('convert',style: TextStyle(color: Colors.black),),
                    style: ButtonStyle(
                      backgroundColor: MaterialStateColor.resolveWith(
                          (states) => Colors.blueAccent),
                    ),
                  ),
                ),
              
            
            const SizedBox(
              width: 10,
            ),
            const SizedBox( height: 15),
            Container(
              child: Text(answer, style:  const TextStyle(color: Colors.white)),
            )
          ],
        ),
      ),
    );
  }
}
