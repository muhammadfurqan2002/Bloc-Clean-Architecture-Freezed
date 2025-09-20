import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class InternetExceptionWidget extends StatelessWidget {
  final VoidCallback onPress;
  const InternetExceptionWidget({super.key,required this.onPress});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height*.15,
        ),
        Icon(Icons.cloud_off,color: Colors.red,size: 50,),
        Padding(padding: EdgeInsets.only(),
         child: Center(child: Text("We're unable to show results.\nPlease check your data\nconnection",
         textAlign: TextAlign.center,style: Theme.of(context).textTheme.displayMedium!.copyWith(
             fontSize: 20
           ),
         ),),
        ),
        ElevatedButton(onPressed:onPress, child:Center(child: Text("RETRY",style: Theme.of(context).textTheme.bodySmall,),))
      ],
    );
  }
}
