import 'package:flutter/material.dart';

class TabItem extends StatelessWidget {
  final String title;
  final IconData count;

  const TabItem({
    super.key,
    required this.title,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return 
    Tab(
      child: 
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(count),
              SizedBox(width: 10,),
              Text(
                title,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
    );
  }
}