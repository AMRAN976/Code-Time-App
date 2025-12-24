import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ignore: must_be_immutable
class Images extends StatelessWidget {
  final double height;
  final double width;
  final bool isImageAsset;
   String? imageAsset;
   Uint8List? imageMemory;
   Images(
     this.height,
     this.width,
     this.isImageAsset,
    {super.key, this.imageAsset, this.imageMemory}
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(100)),
        border: Border.all(color: Colors.blue, width: 0.8),
      ),
      child: ClipOval(
        child:isImageAsset? Image.asset(
          imageAsset!,
          height: 120,
          width: 120,
          fit: BoxFit.cover,
        ):Image.memory(
          imageMemory!,
          height: 120,
          width: 120,
          fit: BoxFit.cover,),
      ),
    );
  }
}
