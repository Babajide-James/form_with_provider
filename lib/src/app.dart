import 'package:flutter/material.dart';
import 'package:form_with_bloc/src/login_screen.dart';

// import '../bloc/bloc.dart';
import '../bloc/provider.dart';

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(context) {
    return Provider(
      child: MaterialApp(
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        ),
        title: 'Login with Provider',
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: Text(
              'Login Page!',
              style: TextStyle(
                color: Theme.of(context).cardColor,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
              // textDirection: TextDirection.rtl,
            ),
            backgroundColor: const Color.fromARGB(255, 62, 131, 64),
          ),
          body: LoginScreen(),
        ),
      ),
    );
  }

  //   Widget button() {
  //     return ;
  //   }
}
