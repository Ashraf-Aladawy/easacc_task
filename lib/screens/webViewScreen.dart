import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewScreen extends StatefulWidget {
  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  String url = 'https://example.com';
  bool loading = true;
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _loadUrl();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(
        onPageStarted: (s) => setState(() => loading = true),
        onPageFinished: (s) => setState(() => loading = false),
      ));
  }

  Future<void> _loadUrl() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      url = prefs.getString('saved_url') ?? 'https://example.com';
    });
    // load later after controller init (use Future.microtask)
    Future.microtask(() => _controller.loadRequest(Uri.parse(url)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('WebView'),
        actions: [
          IconButton(onPressed: () => _controller.reload(), icon: Icon(Icons.refresh)),
          IconButton(
            onPressed: () async {
              final current = await _controller.currentUrl();
              if (current != null) {
                // share or open externally — simple: open in browser
                // (requires url_launcher if you want to open externally)
              }
            },
            icon: Icon(Icons.open_in_browser),
          ),
        ],
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (loading) LinearProgressIndicator(),
        ],
      ),
    );
  }
}
