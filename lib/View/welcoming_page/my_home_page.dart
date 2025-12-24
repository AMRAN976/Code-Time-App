import 'package:flutter/material.dart';
import 'package:flutter_application_4/bloc/Nav_Bar/nav_bar_cubit.dart';
import 'package:flutter_application_4/bloc/Nav_Bar/nav_bar_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyHomePage extends StatelessWidget {
  final TextEditingController s = TextEditingController();
  final List<IconData> navbarIcons = [
    Icons.home,
    Icons.leaderboard,
    Icons.chat,
    Icons.person,
  ];

  MyHomePage({super.key});
  @override
  Widget build(context) {
    return BlocConsumer<NavBarCubit, NavBarStates>(
      builder: (context, state) {
        var cubi = NavBarCubit.get(context);
        var selectedIndex = cubi.currentIndex;
        return Directionality(
          textDirection: TextDirection.rtl,
          child: WillPopScope(
              onWillPop: () async {
                // التحكم في زر الرجوع الخاص بالجوال
                bool shouldPop = await showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text('Are you sure?'),
                    content: Text('Do you want to go back?'),
                    actions: <Widget>[
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(false),
                        child: Text('No'),
                      ),
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(true),
                        child: Text('Yes'),
                      ),
                    ],
                  ),
                );
                
                return shouldPop;
              },
              child: Scaffold(
                body: cubi.pages[cubi.currentIndex],
                bottomNavigationBar: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .bottomNavigationBarTheme
                        .backgroundColor,
                  ),
                  height: 60,
                  padding: const EdgeInsets.only(bottom: 8, left: 20, right: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: navbarIcons.map(
                      (e) {
                        int index = navbarIcons.indexOf(e);
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: Icon(
                                  e,
                                  size: 27,
                                  color: index == selectedIndex
                                      ? Colors.blue
                                      : const Color.fromARGB(
                                          202, 200, 213, 241),
                                ),
                                onPressed: () {
                                  cubi.changeBar(index);
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    ).toList(),
                  ),
                ),
              )),
        );
      },
      listener: (BuildContext context, Object? state) {},
    );
  }
}
