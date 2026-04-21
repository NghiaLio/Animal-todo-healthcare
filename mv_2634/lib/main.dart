import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'views/splashScreen.dart';
import 'views/home/homeScreen.dart';

import 'core/theme/theme.dart';
import 'core/utils/notificationService.dart';
import 'bloc/home/homeBloc.dart';
import 'bloc/todo_schedule/todo_schedule_bloc.dart';
import 'bloc/notifications/notification_bloc.dart';
import 'bloc/notifications/notification_event.dart';
import 'data/repository/notifications/notification_repository_impl.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: ".env");  
  await NotificationService.instance.initialize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeBloc>(create: (context) => HomeBloc()),
        BlocProvider<TodoScheduleBloc>(create: (context) => TodoScheduleBloc()),
        BlocProvider<NotificationBloc>(
          create: (context) => NotificationBloc(
            notificationRepository: NotificationRepositoryImpl(),
          )..add(LoadNotificationsEvent()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const SplashScreen(),
        routes: {'/home': (context) => const HomeScreen()},
      ),
    );
  }
}
