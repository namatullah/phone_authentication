import 'package:flutter_firebase/pages/crud/crud_operation.dart';
import 'package:flutter_firebase/pages/main_page.dart';
import 'package:flutter_firebase/pages/store_data_information.dart';
import 'package:flutter_firebase/pages/todo/todo.dart';
import 'package:flutter_firebase/screens/home.dart';
import 'package:flutter_firebase/screens/welcome.dart';

class AppRoutes {
  static final pages = {
    '/': (context) => Welcome(),
    '/main': (context) => MainPage(),
    '/home': (context) => Home(),
    '/data': (context) => StoreDataInformation(),
    '/crud': (context) => CrudOperation(),
    '/todo': (context) => Todo(),
  };
  static const welcome = '/';
  static const home = '/home';
  static const data = '/data';
  static const main = '/main';
  static const crud = '/crud';
  static const todo = '/todo';
}
