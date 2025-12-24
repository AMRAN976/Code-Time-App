import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_application_4/bloc/image/image_stute.dart';
import 'package:flutter_application_4/main.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ImageGetCubit extends Cubit<ImageGetState> {
  int currentIndex = 0;
  ImageGetCubit() : super(ImageGetInitial());

  Uint8List gatImage() {
    String image;
    image = boxData!.get("image");

    Uint8List imagdecode = base64.decode(image);
    emit(ImageGetLoaded(image));
    return imagdecode;
  }

  void setImage(String k) {
    String image;
    boxData!.put("image", k);
    image = boxData!.get("image");
    emit(ImageGetLoaded(image));
  }
}
