import 'package:currency_converter/curr_conv_mat_page.dart';
import 'package:flutter/material.dart';
//import './pages/curr_conv_mat_page.dart'; ==> relative importing

void main(){
  runApp(MyApp());
}
// Material design --google and cupertino design --apple design
//types of the widgets- 1.stateless,2.stateful -- related UII
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context){
    return const MaterialApp(
      home: CurrConvMaterialPage(),
    ); 
  }
}