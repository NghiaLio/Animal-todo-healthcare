import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'views/splashScreen.dart';
import 'features/home/views/homeScreen.dart';

import 'core/theme/theme.dart';
import 'core/utils/notificationService.dart';
import 'features/home/bloc/homeBloc.dart';
import 'features/todo/bloc/todo_schedule_bloc.dart';
import 'features/notifications/bloc/notification_bloc.dart';
import 'features/notifications/bloc/notification_event.dart';
import 'features/notifications/data/notification_repository_impl.dart';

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
    return ResponsiveBuilder(
      builder: (context, sizingInformation) {
        final isTablet =
            sizingInformation.deviceScreenType == DeviceScreenType.tablet;
        return MultiBlocProvider(
          providers: [
            BlocProvider<HomeBloc>(create: (context) => HomeBloc()),
            BlocProvider<TodoScheduleBloc>(
              create: (context) => TodoScheduleBloc(),
            ),
            BlocProvider<NotificationBloc>(
              create: (context) => NotificationBloc(
                notificationRepository: NotificationRepositoryImpl(),
              )..add(LoadNotificationsEvent()),
            ),
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.getTheme(isTablet),
            home: const SplashScreen(),
            routes: {'/home': (context) => const HomeScreen()},
          ),
        );
      },
    );
  }
}
