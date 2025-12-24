


abstract class ImageGetState {}

class ImageGetInitial extends ImageGetState {}

class ImageGetLoaded extends ImageGetState {
  final String Image;
  ImageGetLoaded(this.Image);
}

