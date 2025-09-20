import 'package:bloc_mvvm/bloc/movie_bloc/movie_bloc.dart';
import 'package:bloc_mvvm/bloc/movie_bloc/movie_event.dart';
import 'package:bloc_mvvm/bloc/movie_bloc/movie_state.dart';
import 'package:bloc_mvvm/config/routes/routes_name.dart';
import 'package:bloc_mvvm/main.dart';
import 'package:bloc_mvvm/storage/local_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../utils/enums.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final MovieBloc movieBloc;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    movieBloc=MovieBloc(movieRepository: getIt());
  }
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>movieBloc..add(FetchMoviesEvent()) ,
      child: Scaffold(
        appBar: AppBar(
          actions: [
            InkWell(
              onTap: () {
                LocalStorage localStorage = LocalStorage();
                localStorage.clearValue("user");
                localStorage.clearValue("isLogin");
                Navigator.pushNamed(context, RoutesName.loginScreen);
              },
              child: Icon(Icons.logout),
            )
          ],
        ),
        body: BlocBuilder<MovieBloc,MovieState>(
          
            builder: (context,state){

          switch(state.movieList.status){

            case null:
              return SizedBox();
            case Status.loading:
              return Center(child: CircularProgressIndicator());
            case Status.error:
              return Center(child: Text("Error Found"),);
            case Status.completed:
              if(state.movieList.data==null){
                return Center(child: Text("No  Data Found"),);
              }else{
                final movie=state.movieList.data!.tvShows;
                return ListView.builder(
                    itemCount: state.movieList.data!.tvShows.length,
                    itemBuilder: (context,index){
                  return Card(
                    child: ListTile(title:Text(movie[index].country.toString()) ,),
                  );
                });
              }
          }
        }),
      ),
    );
  }
}
