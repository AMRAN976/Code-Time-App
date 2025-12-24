import 'package:flutter/widgets.dart';
import 'package:flutter_application_4/View/authentication/login_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:async';
import 'package:flutter_application_4/data/data_list.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';


class OnboardingCubit extends Cubit<int> {
  final PageController pageController = PageController();
  Timer? _timer;

  OnboardingCubit() : super(0) {
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(Duration(seconds: 100), (Timer timer) {
      if (state < onboardingData.length - 1) {
        emit(state + 1);
      } else {
        emit(0);
      }

      pageController.animateToPage(
        state,
        duration: Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  void onPageChanged(int page) {
    emit(page);
  }

   Future<void>  nextPage(BuildContext context) async {
    if (state < onboardingData.length - 1) {
      pageController.nextPage(
        duration: Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
      emit(state + 1);
    } else {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) =>  Login()),
                );
     
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    pageController.dispose();
    return super.close();
  }
}

