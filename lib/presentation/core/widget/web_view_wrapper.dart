// ignore_for_file: unused_field

import 'package:flutter/material.dart';
import 'package:flutter_application_10/presentation/core/widget/full_screen_loading_overlay.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewWrapper extends StatefulWidget {
  const WebViewWrapper({
    super.key,
    required this.url,
    required this.title,
  });

  final String url;
  final String title;

  @override
  State<WebViewWrapper> createState() => _WebViewWrapperState();
}

class _WebViewWrapperState extends State<WebViewWrapper> {
  final ValueNotifier<bool> isLoading = ValueNotifier(true);
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) => isLoading.value = true,
          onPageFinished: (_) => isLoading.value = false,
          onWebResourceError: (_) => isLoading.value = false,
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isLoading,
      builder: (context, loading, child) {
        return FullScreenLoadingOverlay(
          isLoading: loading,
          child: Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.black,
              title: Text(widget.title,style: TextStyle(color:Colors.white,fontWeight: FontWeight.w600,fontSize: 20),),
              leading: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back,color:Colors.white),
              ),
            ),
            body: WebViewWidget(controller: _controller),
          ),
        );
      },
    );
  }
}