import 'package:flutter/material.dart';
// import 'package:flutter_application_4/View/Leaerboard.dart';
import 'package:flutter_application_4/View/chat/grup/group_page.dart';
import 'package:flutter_application_4/View/educational_content/sections/sections.dart';
import 'package:flutter_application_4/View/leaderboard/leaerboard.dart';
import 'package:flutter_application_4/View/profile/profile/profile.dart';
// import 'package:flutter_application_4/View/home.dart';
import 'package:flutter_application_4/bloc/Leaderboard/Leaderboard_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'nav_bar_state.dart';

class NavBarCubit extends Cubit<NavBarStates> {
  NavBarCubit(this.leaderboardCubit) : super(InitialNavBarStates());

  final LeaderboardCubit leaderboardCubit;
  
  static NavBarCubit get(context) {
    return BlocProvider.of(context);
  }
  int currentIndex = 0;
  void changeBar(int value) {
  
    if (currentIndex != value) {
      currentIndex = value;
      emit(ChangeNavBarStates());
    }
  }
  List<Widget> pages = [
    const Sections(),
    const LeaderboardPageq(),
    const ChatGrupPage(),
    const Profile(),
  ];
}