import 'package:bookly/bookly.dart';
import 'package:bookly/core/di/service_locator.dart';
import 'package:bookly/core/network/api_service.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SetUpDi();
  runApp(const Bookly());
}

