import 'dart:async';
import 'package:rxdart/rxdart.dart';
import './validator.dart';

class Bloc with Validator {
  final _fullName = StreamController<String>.broadcast();
  final _email = StreamController<String>.broadcast();
  final _password = StreamController<String>.broadcast();

  Stream<String> get fullName => _fullName.stream.transform(validateName);
  Stream<String> get email => _email.stream.transform(validateEmail);
  Stream<String> get password => _password.stream.transform(validatePassword);
  Stream<bool> get submitButton =>
      Rx.combineLatest3(fullName, email, password, (a, b, c) => true);

  Function(String) get changeFullName => _fullName.sink.add;
  Function(String) get changeEmail => _email.sink.add;
  Function(String) get changePassword => _password.sink.add;

  dispose() {
    _fullName.close();
    _email.close();
    _password.close();
  }
}

// final bloc = Bloc();
