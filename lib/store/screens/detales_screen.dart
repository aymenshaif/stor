import 'package:flutter/material.dart';
import '../constanes/constans.dart';
import '../widgets/detales_screen/detales_body.dart';



class DetalesScreen extends StatefulWidget {
  const DetalesScreen({super.key,this.prodect});
  final prodect;

  @override
  State<DetalesScreen> createState() => _DetalesScreenState();
}

class _DetalesScreenState extends State<DetalesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: AppBar(
        backgroundColor: kBackgroundColor,

        leading: IconButton(
          padding: EdgeInsets.symmetric(horizontal: kDefaultPadding),
          onPressed: (){
            Navigator.pop(context);
          },
          icon: Icon( Icons.arrow_back,color: kPrimaryColor),
          

        ),
        title: Text('رجوع',style: Theme.of(context).textTheme.bodyMedium,),
      ),
      body:DetalesBody(prodect: widget.prodect,) ,
    );
  }
}


