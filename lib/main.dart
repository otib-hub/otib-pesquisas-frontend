import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otib_pesquisas/ui/views/login_page.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
return ScreenUtilInit(
      designSize: Size(393, 852),
    builder: (context, child) {
      return ShadApp(
        title: "Otib Pesquisas",
        theme: ShadThemeData(colorScheme: ShadBlueColorScheme.dark(), brightness: Brightness.dark),
        darkTheme: ShadThemeData(colorScheme: ShadBlueColorScheme.dark(), brightness: Brightness.dark),
        home: child,
      );
      
    },
    child: LoginPage(),
);
  }
}

