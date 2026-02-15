import 'package:bloctest/bloc/internat_bloc/internet_bloc.dart';
import 'package:bloctest/bloc/internat_bloc/internet_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home Screen')),
      body: Center(
        child: BlocBuilder<InternetBloc, InternetState>(
          builder: (context, state) {
            if (state is InternetGainedState) {
              return Text('Internet Connected');
            } else if (state is InternetLostState) {
              return Text('Internet Disconnected');
            } else {
              return Text('Loading...');
            }   
          },
        ),
      ),
    );
  }
}
