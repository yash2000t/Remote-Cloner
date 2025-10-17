import 'package:flutter/material.dart';
import 'device_editor_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // List to store cloned devices (empty initially)
  final List<String> clonedDevices = [];

  void _navigateToDeviceEditor() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const DeviceEditorPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('IR Remote Cloner'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _navigateToDeviceEditor,
            tooltip: 'Add Device',
          ),
        ],
      ),
      body: clonedDevices.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.devices_other, size: 80, color: Colors.grey),
                  const SizedBox(height: 20),
                  const Text(
                    'No devices cloned yet',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton.icon(
                    onPressed: _navigateToDeviceEditor,
                    icon: const Icon(Icons.add),
                    label: const Text('Select The Device Want to Clone'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      textStyle: const TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(12.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: clonedDevices.length,
                itemBuilder: (context, index) {
                  final device = clonedDevices[index];
                  return Card(
                    color: Colors.blue.shade100,
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: InkWell(
                      onTap: () {
                        // TODO: Open device control page
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Opening: $device')),
                        );
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.tv,
                              size: 40,
                              color: Colors.black87,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              device,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
