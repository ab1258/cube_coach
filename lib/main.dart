import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app/app_router.dart';
import 'app/theme.dart';
import 'services/timer_service.dart';
import 'services/ble_service.dart';
import 'services/formula_store.dart';
void main() {
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => TimerService()),
      ChangeNotifierProvider(create: (_) => BleService()),
      ChangeNotifierProvider(create: (_) => FormulaStore()),
    ],
    child: MaterialApp.router(
      title: 'Cube Coach',
      theme: darkTheme,
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    ),
  ));
}
