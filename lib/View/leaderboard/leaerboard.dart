import 'package:flutter/material.dart';
import 'package:flutter_application_4/View/leaderboard/page_leaerboard.dart';

import 'package:flutter_application_4/View/profile/no_concte/no_concte.dart';
import 'package:flutter_application_4/bloc/Leaderboard/Leaderboard_cubit.dart';
import 'package:flutter_application_4/bloc/Leaderboard/Leaderboard_state.dart';
import 'package:flutter_application_4/main.dart';
import 'package:flutter_application_4/widget/TabBar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class LeaderboardPageq extends StatelessWidget {
  const LeaderboardPageq({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<LeaderboardCubit>(
      create: (context) {
        final cubit = LeaderboardCubit();
        cubit.leaderboard(boxData!.get("LanguageID"));
        cubit.startAutoRefresh(boxData!.get("LanguageID"));
        return cubit;
      },
      child: const Leaerboard(),
    );
  }
}

class Leaerboard extends StatelessWidget {
  const Leaerboard({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 2,
        child: Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              appBar: AppBar(
                title: const Text(
                  "لوحة المتصدرين",
                  style: TextStyle(
                    fontFamily: 'Lyon Arabic Display',
                    color: Color.fromRGBO(48, 128, 217, 1),
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                elevation: 0,
                actions: [
                  InkWell(
                    onTap: () {
                      // Navigator.push(
                          // context,
                          // MaterialPageRoute(
                              // builder: (context) => OnboardingScreen()));
                    },
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Icon(
                        Icons.leaderboard_outlined,
                        color: Color.fromRGBO(48, 128, 217, 1),
                      ),
                    ),
                  )
                ],
                automaticallyImplyLeading: false,
                backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
              ),
              body: BlocBuilder<LeaderboardCubit, LeaderboardState>(
                // BlocProvider.of<LeaderboardCubit>(context).startAutoRefresh(2);
                builder: (context, state) {
                  if (state is LeaderboardLoadingaa) {
                    return const Scaffold(
                        body: Center(child: CircularProgressIndicator()));
                  } else if (state is LeaderboardLoaded) {
                    return Container(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 10,
                          ),
                          ClipRRect(
                            borderRadius:
                                const BorderRadius.all(Radius.circular(10)),
                            child: Container(
                              height: 45,
                              width: 370,
                              decoration: const BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                                color: Color.fromRGBO(248, 252, 255, 1),
                              ),
                              child: TabBar(
                                indicatorSize: TabBarIndicatorSize.tab,
                                dividerColor:
                                    const Color.fromRGBO(48, 128, 217, 1),
                                indicator: const BoxDecoration(
                                  color: Color.fromRGBO(48, 128, 217, 1),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                ),
                                labelColor: Colors.white,
                                unselectedLabelColor:
                                    const Color.fromRGBO(48, 128, 217, 1),
                                tabs: [
                                  const TabItem(
                                    title: 'جميع اللغات',
                                    count: Icons.language,
                                  ),
                                  TabItem(
                                    title: boxData!.get("languageName"),
                                    count: Icons.gpp_good_outlined,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: TabBarView(
                              children: [
                                PageLeaerboard(
    dataLeaerboard: state.query1Data),
                                PageLeaerboard(
                                    dataLeaerboard: state.query2Data),
                                
                                
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  } else if (state is DataError) {
                    final isDarkMode =
                        Theme.of(context).brightness == Brightness.dark;
                    return NoConcte(
                      isDarkMode: isDarkMode,
                      padding: 7,
                    );
                  } else {
                    return const Center(child: Text('Something went wrong!'));
                  }
                },
              ),
            )));
  }
}
