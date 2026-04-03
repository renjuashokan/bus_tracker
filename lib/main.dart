import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'settings_screen.dart';
import 'services/storage_service.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: WebViewScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class WebViewScreen extends StatefulWidget {
  const WebViewScreen({super.key});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  WebViewController? controller; // ✅ NO late

  String url = "https://www.google.com";
  List<Map<String, String>> urls = [];
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    loadUrl();
  }

  Future<void> openInBrowser() async {
    if (url.isEmpty) return;

    final uri = Uri.parse(url);

    final success = await launchUrl(uri, mode: LaunchMode.externalApplication);

    if (!mounted) return; // ✅ important

    if (!success) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Could not open browser")));
    }
  }

  Future<void> loadUrl() async {
    final savedUrls = await StorageService.getUrls();
    final index = await StorageService.getSelectedIndex();

    final safeIndex = savedUrls.isNotEmpty && index < savedUrls.length
        ? index
        : 0;

    final selectedUrl = savedUrls.isNotEmpty
        ? savedUrls[safeIndex]["url"]!
        : "https://www.google.com";

    final newController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(selectedUrl));

    setState(() {
      urls = savedUrls;
      selectedIndex = safeIndex;
      url = selectedUrl;
      controller = newController;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: urls.isEmpty
            ? const Text("Bus Tracker")
            : DropdownButton<int>(
                value: selectedIndex,
                underline: const SizedBox(),
                items: List.generate(urls.length, (index) {
                  return DropdownMenuItem(
                    value: index,
                    child: Text(urls[index]["name"]!),
                  );
                }),
                onChanged: (value) async {
                  if (value == null) return;

                  await StorageService.setSelectedIndex(value);
                  loadUrl();
                },
              ),
        actions: [
          IconButton(
            tooltip: "Open in Browser",
            icon: const Icon(Icons.open_in_browser),
            onPressed: openInBrowser,
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );

              if (!mounted) return; // ✅ important

              loadUrl();
            },
          ),
        ],
      ),
      body: controller == null
          ? const Center(child: CircularProgressIndicator())
          : WebViewWidget(controller: controller!),
    );
  }
}
