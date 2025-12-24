import 'package:flutter/material.dart';
import 'package:flutter_application_4/bloc/webview/web_view_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:webview_flutter/webview_flutter.dart';


class WebviewPage extends StatelessWidget {
  final String url;
  final String name;
  const WebviewPage({super.key, required this.url, required this.name});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WebViewCubit()..initialize(url),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: const Color.fromRGBO(239, 246, 254, 1),
            elevation: 0,
            title: Text(
              "محرر أكواد $name",
              style: const TextStyle(
                fontFamily: 'Lyon Arabic Display',
                color: Color.fromRGBO(48, 128, 217, 1),
                fontSize: 17,
                fontWeight: FontWeight.w500,
              ),
            ),
            leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(
                Icons.close,
                color: Colors.blue,
                size: 25,
              )),
            centerTitle: true,
          ),
          body: Stack(
            children: [
              BlocBuilder<WebViewCubit, bool>(
                builder: (context, isLoading) {
                  return isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : WebViewWidget(controller: context.read<WebViewCubit>().controller!);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}