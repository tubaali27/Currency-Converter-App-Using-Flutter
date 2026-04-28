import 'package:flutter/material.dart';
import 'package:fyp/components/AnytoAny.dart';
import 'package:fyp/components/usdtoany.dart';
import 'package:fyp/functions/fetchrates.dart';
import 'package:fyp/models/ratesmodel.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late Future<RatesModel> result;
  //late Future<Map<dynamic, dynamic>> allCurrencies;
  late Future<Map> allCurrencies;
  Color mainColor = Colors.black12;

  final formkey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    result = fetchrates();
    allCurrencies = fetchcurrencies();
  }

  Widget build(BuildContext context) {
    var h = MediaQuery.of(context).size.height;
    var w = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.black,
          title: const Text("Currency Converter Application"),
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
          centerTitle: true,
        ),
        body: Container(
          decoration: BoxDecoration(
          
            image: DecorationImage(
             image: AssetImage("assets/images.png"),
             fit: BoxFit.fill,
            ),
          ),
          child: SingleChildScrollView(
            child: Form(
              key: formkey,
              child: FutureBuilder<RatesModel>(
                future: result,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  return Center(
                      child: FutureBuilder<Map>(
                    future: allCurrencies,
                    builder: (context, currSnapShot) {
                      if (currSnapShot.connectionState ==
                          ConnectionState.waiting) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }
                      return Column(
                        children: [
                          UsdToAny(
                              rates: snapshot.data!.rates,
                              currencies: currSnapShot.data!),
                          SizedBox(
                            height: 75,
                          ),
                          AnytoAny(
                              rates: snapshot.data!.rates,
                              currencies: currSnapShot.data!)
                        ],
                      );
                    },
                  ));
                },
              ),
            ),
          ),
        ));
    
  }
}
