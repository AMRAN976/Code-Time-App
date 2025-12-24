
import 'package:flutter/material.dart';

class NoConcte extends StatelessWidget {
  const NoConcte({
    super.key,
    required this.isDarkMode, required this.padding,
  });
  final int padding;
  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    return Container(
      color:  Theme.of(context).scaffoldBackgroundColor,
      padding: EdgeInsets.only(top:MediaQuery.of(context).size.height/padding),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Center(
                child: Image.asset(
                  "assets/imiges/no_network/noConct.png",
                  height: 280,
                  width: 280,
                ),
              ),
              const Text('يبدو أن هناك خلل!',
              style: TextStyle(
                color: Colors.blue,
                fontSize: 19,
                fontFamily: 'Lyon Arabic Display',
                fontWeight: FontWeight.w700,
              ),
              ),
              const SizedBox(height: 20,),
              Text("هناك مشكلة في الاتصال بقاعدة البيانات",
               style: TextStyle(
                color: isDarkMode
                  ? Colors.white
                  :const Color.fromRGBO(15, 46, 110, 1),
                fontSize: 15,
                fontFamily: 'Lyon Arabic Display',
                fontWeight: FontWeight.w600,
              ),
               )
        ],
      )),
    );
  }
}
