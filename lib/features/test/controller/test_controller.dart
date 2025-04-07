import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../domain/services/test_service.dart';

class TestController with ChangeNotifier {
  final TestService service;

  TestController({required this.service});
}
