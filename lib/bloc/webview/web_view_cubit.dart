import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewCubit extends Cubit<bool> {
  WebViewController? _controller;

  WebViewCubit() : super(true);

  void initialize(String url) async {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            emit(true); // عرض مؤشر التحميل
          },
          onPageFinished: (String url) {
            hideElements();
            emit(false); // إخفاء مؤشر التحميل
          },
        ),
      )
      ..loadRequest(Uri.parse(url));
  }

  void hideElements() {
    _controller?.runJavaScript(
      '''document.querySelector('.header').style.display='none';
         document.querySelector('div.header').style.display='none';
         document.querySelector('button.share-button-mob').style.display='none';
         document.querySelector('div.mobile-top-bar-run-button').style.display='none';
         document.querySelector('div.ace_scroller').style.background='rgb(255 255 255 1)';'''
    );
  }

  WebViewController? get controller => _controller;
}