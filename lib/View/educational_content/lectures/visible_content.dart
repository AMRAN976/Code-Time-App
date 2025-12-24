import 'package:flutter/material.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class VisibleContent extends StatelessWidget {
  const VisibleContent({
    super.key,
    required this.controller,
  });

  final YoutubePlayerController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
          top: 100.0, left: 8, right: 8),
      child: ListView(
        children: [
          const SizedBox(height: 90),
          SizedBox(
            height: 250,
            child: Stack(
              children: [
                const Center(
                    child: CircularProgressIndicator()),
                Positioned(
                  top: 0, 
                  left: 0,
                  right: 0,
                  child: Center(
                    child: YoutubePlayerIFrame(
                      controller: controller,
                      aspectRatio: 16 / 9,
                    ),
                  ),
                )
              ],
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(
                  Icons.play_arrow,
                  size: 30,
                  color: Colors.blue,
                ),
                onPressed: () {
                  controller.play();
                },
              ),
              IconButton(
                icon: const Icon(
                  Icons.pause,
                  size: 30,
                  color: Colors.blue,
                ),
                onPressed: () {
                  controller.pause();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}