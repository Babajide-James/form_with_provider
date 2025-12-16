import 'package:flutter/material.dart';
import '../bloc/bloc.dart';
import '../bloc/provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(context) {
    final bloc = Provider.of(context)!.bloc;
    return Container(
      margin: EdgeInsets.only(top: 100, left: 20, right: 20),
      child: Column(
        children: [
          Icon(
            Icons.lock_open,
            size: 100,
            color: const Color.fromARGB(255, 47, 95, 51),
          ),
          name(bloc),
          SizedBox(height: 20),
          eMail(bloc),
          SizedBox(height: 20),
          passWord(bloc),
          SizedBox(height: 20),
          submit(bloc),
        ],
      ),
    );
  }

  Widget name(Bloc bloc) {
    return StreamBuilder(
      stream: bloc.fullName,
      builder: (context, snapshot) {
        return TextField(
          onChanged: bloc.changeFullName,
          decoration: InputDecoration(
            hintText: 'Name',
            labelText: 'Full Name',
            border: OutlineInputBorder(),
            errorText: snapshot.hasError ? snapshot.error.toString() : null,
          ),
        );
      },
    );
  }

  Widget eMail(Bloc bloc) {
    return StreamBuilder(
      stream: bloc.email,
      builder: (context, snapshot) {
        return TextField(
          onChanged: bloc.changeEmail,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            hintText: 'you@gmail.com',
            labelText: 'Email Address',
            border: OutlineInputBorder(),
            errorText: snapshot.hasError ? snapshot.error.toString() : null,
          ),
        );
      },
    );
  }

  Widget passWord(Bloc bloc) {
    return StreamBuilder(
      stream: bloc.password,
      builder: (context, snapshot) {
        return TextField(
          onChanged: bloc.changePassword,
          obscureText: true,
          decoration: InputDecoration(
            errorText: snapshot.hasError ? snapshot.error.toString() : null,
            hintText: '\$*4rj/',
            labelText: 'Strong Password',
            border: OutlineInputBorder(),
          ),
        );
      },
    );
  }

  Widget submit(Bloc bloc) {
    return StreamBuilder(
      stream: bloc.submitButton,
      builder: (context, snapshot) {
        return ElevatedButton(
          onPressed: snapshot.hasData
              ? () {
                  print('great input');
                }
              : null,

          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 43, 91, 45),
            foregroundColor: Colors.white,
          ),
          child: Text('Submit!'),
        );
      },
    );
  }
}
