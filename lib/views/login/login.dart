import 'package:bloc_mvvm/bloc/login_bloc/login_bloc.dart';
import 'package:bloc_mvvm/bloc/login_bloc/login_event.dart';
import 'package:bloc_mvvm/bloc/login_bloc/login_state.dart';
import 'package:bloc_mvvm/config/routes/routes_name.dart';
import 'package:bloc_mvvm/repositories/auth/login_repo.dart';
import 'package:bloc_mvvm/utils/enums.dart';
import 'package:bloc_mvvm/utils/flush_bar_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../main.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  final passwordFocusNode = FocusNode();
  final emailFocusNode = FocusNode();

  final _formKey = GlobalKey<FormState>();

  late final LoginBloc _loginBloc;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _loginBloc = LoginBloc(loginRepository:getIt());
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _loginBloc,
      child: Scaffold(
        body: Column(
          children: [
            Form(
                key: _formKey,
                child: Column(
                  children: [
                    BlocBuilder<LoginBloc, LoginState>(
                      buildWhen: (current, prev) => current.email != prev.email,
                      builder: (context, state) {
                        return TextFormField(
                          keyboardType: TextInputType.emailAddress,
                          focusNode: emailFocusNode,
                          decoration: InputDecoration(
                            hintText: "Email",
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (val) {
                            context.read<LoginBloc>().add(
                                OnEmailChanged(email: val));
                          },
                          validator: (val) {
                            if (val!.isEmpty) {
                              return "Enter Email";
                            }
                            return null;
                          },
                          onFieldSubmitted: (val) {},
                        );
                      },
                    ),
                    SizedBox(height: 20,),
                    BlocBuilder<LoginBloc, LoginState>(
                      buildWhen: (current, prev) =>
                      current.password != prev.password,
                      builder: (context, state) {
                        return TextFormField(
                          keyboardType: TextInputType.text,
                          focusNode: passwordFocusNode,
                          obscureText: true,
                          decoration: InputDecoration(
                            hintText: "Password",
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (val) {
                            context.read<LoginBloc>().add(
                                OnPasswordChanged(password: val));
                          },
                          validator: (val) {
                            if (val!.isEmpty) {
                              return "Enter Password";
                            }
                            return null;
                          },
                          onFieldSubmitted: (val) {},
                        );
                      },
                    ),
                    SizedBox(height: 20,),
                    BlocListener<LoginBloc,LoginState>(
                      listenWhen: (current,previous)=>current.postAPiStatus!=previous.postAPiStatus,
                      listener: (context, state) {
                        if(state.postAPiStatus==PostAPiStatus.error){
                          FlushBarHelper.flushBarErrorMessage("Login Failed", context);
                        }

                        if(state.postAPiStatus==PostAPiStatus.success){
                            Navigator.pushNamed(context,RoutesName.homeScreen);
                        }
                      },
                      child: BlocBuilder<LoginBloc, LoginState>(
                        buildWhen: (current, prev) => false,
                        builder: (context, state) {
                          return ElevatedButton(onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              print("i'm here");
                              context.read<LoginBloc>().add(SubmitEvent());
                            }
                          }, child: state.postAPiStatus==PostAPiStatus.loading? CircularProgressIndicator(): Text("Login"));
                        },
                      ),
                    )
                  ],
                ))

          ],
        ),
      ),
    );
  }
}
