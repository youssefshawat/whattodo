import 'package:flutter/material.dart';
import 'package:whattodo/bloc/bloc_provider.dart';
import 'package:whattodo/pages/tasks/bloc/task_bloc.dart';
import 'package:whattodo/pages/labels/label_db.dart';
import 'package:whattodo/pages/projects/project_db.dart';
import 'package:whattodo/pages/projects/project.dart';
import 'package:whattodo/pages/about/about_us.dart';
import 'package:whattodo/pages/home/home_bloc.dart';
import 'package:whattodo/pages/labels/label_bloc.dart';
import 'package:whattodo/pages/labels/label_widget.dart';
import 'package:whattodo/pages/projects/project_bloc.dart';
import 'package:whattodo/pages/projects/project_widget.dart';
import 'package:whattodo/utils/keys.dart';
import 'package:whattodo/utils/extension.dart';

class SideDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    HomeBloc homeBloc = BlocProvider.of(context);
    return Drawer(
      child: ListView(
        padding: EdgeInsets.all(0.0),
        children: <Widget>[
          UserAccountsDrawerHeader(
            accountName: Text("Youssef Shawat"),
            accountEmail: Text("youssefshawat0@gmail.com"),
            otherAccountsPictures: <Widget>[
              IconButton(
                  icon: Icon(
                    Icons.info,
                    color: Colors.white,
                    size: 36.0,
                  ),
                  onPressed: () async {
                    await context.adaptiveNavigate(
                        SCREEN.ABOUT, AboutUsScreen());
                  })
            ],
            currentAccountPicture: CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: Text(
                "YS",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          ListTile(
              leading: Icon(Icons.inbox),
              title: Text(
                "Inbox",
                key: ValueKey(SideDrawerKeys.INBOX),
              ),
              onTap: () {
                var project = Project.getInbox();
                homeBloc.applyFilter(
                    project.name, Filter.byProject(project.id!));
                context.safePop();
              }),
          ListTile(
              onTap: () {
                homeBloc.applyFilter("Today", Filter.byToday());
                context.safePop();
              },
              leading: Icon(Icons.calendar_today),
              title: Text(
                "Today",
                key: ValueKey(SideDrawerKeys.TODAY),
              )),
          ListTile(
            onTap: () {
              homeBloc.applyFilter("Next 7 Days", Filter.byNextWeek());
              context.safePop();
            },
            leading: Icon(Icons.calendar_today),
            title: Text(
              "Next 7 Days",
              key: ValueKey(SideDrawerKeys.NEXT_7_DAYS),
            ),
          ),
          BlocProvider(
            bloc: ProjectBloc(ProjectDB.get()),
            child: ProjectPage(),
          ),
          BlocProvider(
            bloc: LabelBloc(LabelDB.get()),
            child: LabelPage(),
          )
        ],
      ),
    );
  }
}
