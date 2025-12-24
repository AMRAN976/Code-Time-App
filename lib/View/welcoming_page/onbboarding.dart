
import 'package:flutter/material.dart';
import 'package:flutter_application_4/bloc/onboarding/onbboarding_cubit.dart';
import 'package:flutter_application_4/widget/button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_4/data/data_list.dart';

class OnboardingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OnboardingCubit(),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          body: BlocBuilder<OnboardingCubit, int>(
            builder: (context, currentPage) {
              final cubit = context.read<OnboardingCubit>();
              return Container(
                color: Theme.of(context).scaffoldBackgroundColor,
                child: Stack(
                  children: [
                    PageView.builder(
                      controller: cubit.pageController,
                      onPageChanged: cubit.onPageChanged,
                      itemCount: onboardingData.length,
                      itemBuilder: (context, index) {
                        final data = onboardingData[index];
                        return Padding(
                          padding: EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              SizedBox(height: 150,),
                              Expanded(
                                flex: 5,
                                child: Container(
                                   margin: EdgeInsets.only(top: 50),
                                  child: Column(
                                    children: [
                                      Container(
                                        height: 300,
                                        width: 300,
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                            image: AssetImage(data['image']!,),
                                            
                                          ),
                                          borderRadius: BorderRadius.circular(15),
                                        ),
                                      ),
                                      SizedBox(height: 10,),
                                       Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: List.generate(
                                          onboardingData.length,
                                          (index) => buildDot(index, context, currentPage),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          
                              Expanded(
                                flex: 3,
                                child: Container(
                                 
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                   Text(
                                    data['title']!,
                                        style: TextStyle(
                                          fontFamily: 'Lyon Arabic Display',
                                          color: Colors.blue,
                                          fontSize: 25,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 25),
                                      Text(
                                        data['description']!,
                                        textAlign: TextAlign.center,
                                        style: Theme.of(context).textTheme.bodyLarge,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                             
                              Expanded(
                                flex: 1,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      // Row(
                                        // mainAxisAlignment: MainAxisAlignment.center,
                                        // children: List.generate(
                                          // onboardingData.length,
                                          // (index) => buildDot(index, context, currentPage),
                                        // ),
                                      // ),
                                      ButtonCodeTime(
                                        height: 50,
                                        width: 380,
                                        title: currentPage < onboardingData.length - 1
                                              ? 'التالي'
                                              : 'ابدأ الآن',
                                        functiona:() {
                                           cubit.nextPage(context);
                                        },
                                      ),
                                      
                                    ],
                                  ),
                                ),
                              ),
                             
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget buildDot(int index, BuildContext context, int currentPage) {
    return Container(
      height: 6,
      width: currentPage == index ?20:10,
      margin: const EdgeInsets.only(left: 5),
      decoration: BoxDecoration(
     borderRadius: BorderRadius.all(Radius.circular(10)),
        color: currentPage == index ? Colors.blueAccent : const Color.fromARGB(183, 158, 158, 158),
      ),
    );
  }
}