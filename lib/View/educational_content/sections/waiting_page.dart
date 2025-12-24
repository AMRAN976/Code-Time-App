  import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

AppBar buildAppBar(context) {
    return AppBar(
      elevation: 0.04,
      backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      leadingWidth: 250,
      leading: Row(
        children: [
          const SizedBox(width: 10),
          Skeletonizer(
            child: Container(
              height: 43,
              width: 43,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(50)),
                border: Border.all(color: Colors.blue, width: 0.8),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Skeletonizer(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 10,
                  width: 100,
                  color: Colors.grey[300],
                ),
                const SizedBox(height: 7),
                Container(
                  height: 10,
                  width: 80,
                  color: Colors.grey[300],
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.all(4.0),
          child: Row(
            children: [
              Skeletonizer(
                child: Container(
                  height: 17,
                  width: 50,
                  color: Colors.grey[300],
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.emoji_events_outlined,
                  color: Color.fromARGB(255, 48, 128, 215),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildSkeletonBody(context) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        children: [
          const SizedBox(height: 100),
          Expanded(
            flex: 4,
            child: Skeletonizer(
                child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color:const Color.fromARGB(82, 185, 221, 250),
                  borderRadius: BorderRadius.circular(10),
                ),
                height: 200,
              ),
            )),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(right: 150),
              scrollDirection: Axis.horizontal,
              itemCount: 5,
              itemBuilder: (context, index) {
                return Center(
                  child: Skeletonizer(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      height: 6,
                      width: index == 0 ? 16 : 6,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }