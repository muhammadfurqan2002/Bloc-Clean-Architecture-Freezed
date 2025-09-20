import 'package:bloc_mvvm/views/services/splash/splash_services.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  SplashServices sp=SplashServices();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    sp.isLogin(context);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Center(child:TextButton(onPressed: (){}, child:Text("Home"))),
    );
  }
}
