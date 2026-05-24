import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/providers/calendar_provider.dart';
import 'core/theme/app_theme.dart';
import 'screens/calendar_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852), // iPhone 14 Pro dimensions
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => CalendarProvider()),
          ],
          child: MaterialApp(
            title: 'AI Smart Calendar',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.darkTheme,
            home: const CalendarScreen(),
          ),
        );
      },
    );
  }
}
