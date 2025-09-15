import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bhorosha (WBSEDCL)',
      theme: ThemeData(useMaterial3: true),
      home: const WebViewApp(),
    );
  }
}

class WebViewApp extends StatefulWidget {
  const WebViewApp({super.key});

  @override
  State<WebViewApp> createState() => _WebViewAppState();
}

class _WebViewAppState extends State<WebViewApp> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      // Remove blue background (was duplicating splash)
      // ..setBackgroundColor(const Color(0xFF97D2FF))
      ..loadRequest(Uri.parse('https://epension.wbsedcl.in'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // background defaults to white, so no fake splash shows
      body: SafeArea(
        child: WebViewWidget(controller: _controller),
      ),
    );
  }
}
