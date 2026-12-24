import 'package:flutter/material.dart';
import 'package:whattodo/bloc/bloc_provider.dart';
import 'package:whattodo/pages/about/about_us.dart';
import 'package:whattodo/pages/home/home.dart';
import 'package:whattodo/pages/home/home_bloc.dart';
import 'package:whattodo/pages/home/side_drawer.dart';
import 'package:whattodo/pages/labels/label_widget.dart';
import 'package:whattodo/pages/projects/project_widget.dart';
import 'package:whattodo/pages/tasks/add_task.dart';
import 'package:whattodo/pages/tasks/task_completed/task_complted.dart';
import 'package:whattodo/utils/extension.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFFDE4435);
    final theme = ThemeData(
      primaryColor: primaryColor,
      visualDensity: VisualDensity.adaptivePlatformDensity,
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: theme.copyWith(
        colorScheme: theme.colorScheme.copyWith(
          secondary: Colors.orange,
          primary: primaryColor,
        ),
      ),
      home: BlocProvider(
        bloc: HomeBloc(),
        child: AdaptiveHome(),
      ),
    );
  }
}

class AdaptiveHome extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return context.isWiderScreen() ? WiderHomePage() : HomePage();
  }
}

class WiderHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final homeBloc = context.bloc<HomeBloc>();
    return Row(
      children: [
        Expanded(
          child: StreamBuilder<SCREEN>(
              stream: homeBloc.screens,
              builder: (context, snapshot) {
                //Refresh side drawer whenever screen is updated
                return SideDrawer();
              }),
          flex: 2,
        ),
        SizedBox(
          width: 0.5,
        ),
        Expanded(
          child: StreamBuilder<SCREEN>(
              stream: homeBloc.screens,
              builder: (context, snapshot) {
                final screen = snapshot.data;
                if (screen != null) {
                  switch (screen) {
                    case SCREEN.ABOUT:
                      return AboutUsScreen();
                    case SCREEN.ADD_TASK:
                      return AddTaskProvider();
                    case SCREEN.COMPLETED_TASK:
                      return TaskCompletedPage();
                    case SCREEN.ADD_PROJECT:
                      return AddProjectPage();
                    case SCREEN.ADD_LABEL:
                      return AddLabelPage();
                    case SCREEN.HOME:
                      return HomePage();
                  }
                }
                return HomePage();
              }),
          flex: 5,
        )
      ],
    );
  }
}
