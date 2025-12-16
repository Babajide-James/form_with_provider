import 'dart:async';

mixin Validator {
  final validateName = StreamTransformer<String, String>.fromHandlers(
    handleData: (name, sink) {
      if (name.contains(' ')) {
        sink.add(name);
      } else {
        sink.addError('input your full name');
      }
    },
  );

  final validateEmail = StreamTransformer<String, String>.fromHandlers(
    handleData: (email, sink) {
      if (email.contains('@') && email.contains('.com')) {
        sink.add(email);
      } else {
        sink.addError('Invalid email');
      }
    },
  );

  final validatePassword = StreamTransformer<String, String>.fromHandlers(
    handleData: (password, sink) {
      if (password.length >= 4) {
        sink.add(password);
      } else {
        sink.addError('character must be more than 4');
      }
    },
  );
}
