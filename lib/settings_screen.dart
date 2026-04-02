import 'package:flutter/material.dart';
import 'services/storage_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  List<Map<String, String>> urls = [];

  final nameController = TextEditingController();
  final urlController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadUrls();
  }

  Future<void> loadUrls() async {
    final data = await StorageService.getUrls();
    setState(() {
      urls = data;
    });
  }

  Future<void> addUrl() async {
    if (nameController.text.isEmpty || urlController.text.isEmpty) return;

    urls.add({"name": nameController.text, "url": urlController.text});

    await StorageService.saveUrls(urls);

    nameController.clear();
    urlController.clear();

    loadUrls();
  }

  Future<void> deleteUrl(int index) async {
    urls.removeAt(index);
    await StorageService.saveUrls(urls);
    loadUrls();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Name"),
            ),
            TextField(
              controller: urlController,
              decoration: const InputDecoration(labelText: "URL"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: addUrl, child: const Text("Add")),
            const Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: urls.length,
                itemBuilder: (context, index) {
                  final item = urls[index];
                  return ListTile(
                    title: Text(item["name"] ?? ""),
                    subtitle: Text(item["url"] ?? ""),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => deleteUrl(index),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
