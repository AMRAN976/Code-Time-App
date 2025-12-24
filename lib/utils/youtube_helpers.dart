String extractYoutubeVideoId(String url) {
  final RegExp regExp = RegExp(
    r'(?:v=|\/)([0-9A-Za-z_-]{11}).*',
  );

  final match = regExp.firstMatch(url);
  return match != null ? match.group(1)! : "";
}