import 'package:flutter/material.dart';
import 'remote_create_page.dart';

class DeviceEditorPage extends StatefulWidget {
  const DeviceEditorPage({super.key});

  @override
  State<DeviceEditorPage> createState() => _DeviceEditorPageState();
}

class _DeviceEditorPageState extends State<DeviceEditorPage> {
  final _formKey = GlobalKey<FormState>();
  final _deviceNameController = TextEditingController();
  final _brandController = TextEditingController();
  final _modelController = TextEditingController();

  String? _selectedDeviceType;

  final List<Map<String, dynamic>> deviceTypes = const [
    {'name': 'TV', 'icon': Icons.tv},
    {'name': 'AC', 'icon': Icons.ac_unit},
    {'name': 'Fan', 'icon': Icons.wind_power},
    {'name': 'Smart Box', 'icon': Icons.router},
    {'name': 'DVD Player', 'icon': Icons.album},
    {'name': 'Projector', 'icon': Icons.videocam},
    {'name': 'A/V Receiver', 'icon': Icons.speaker},
    {'name': 'Camera', 'icon': Icons.camera_alt},
    {'name': 'Set-top Box', 'icon': Icons.settings_input_antenna},
  ];

  @override
  void dispose() {
    _deviceNameController.dispose();
    _brandController.dispose();
    _modelController.dispose();
    super.dispose();
  }

  void _saveDevice() {
    if (_formKey.currentState!.validate()) {
      // Navigate to Remote Create Page with device data
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => RemoteCreatePage(
            deviceType: _selectedDeviceType!,
            deviceName: _deviceNameController.text,
            brand: _brandController.text,
            model: _modelController.text,
          ),
        ),
      );
    }
  }

  void _cancel() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add New Device'), centerTitle: true),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Device Type Dropdown
                    const Text(
                      'Select Device Type',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: _selectedDeviceType,
                      decoration: InputDecoration(
                        hintText: 'Choose a device type',
                        prefixIcon: _selectedDeviceType != null
                            ? Icon(
                                deviceTypes.firstWhere(
                                      (d) => d['name'] == _selectedDeviceType,
                                    )['icon']
                                    as IconData,
                                color: Colors.blue,
                              )
                            : const Icon(Icons.devices),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                      ),
                      items: deviceTypes.map((device) {
                        final name = device['name'] as String;
                        final icon = device['icon'] as IconData;
                        return DropdownMenuItem<String>(
                          value: name,
                          child: Row(
                            children: [
                              Icon(icon, size: 20, color: Colors.blue),
                              const SizedBox(width: 12),
                              Text(name),
                            ],
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedDeviceType = value;
                        });
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please select a device type';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),

                    // Device Name
                    const Text(
                      'Device Name',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _deviceNameController,
                      decoration: InputDecoration(
                        hintText: 'e.g., Living Room TV',
                        prefixIcon: const Icon(Icons.label),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a device name';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),

                    // Brand
                    const Text(
                      'Brand',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _brandController,
                      decoration: InputDecoration(
                        hintText: 'e.g., Samsung, LG, Sony',
                        prefixIcon: const Icon(Icons.business),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter the brand';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),

                    // Model
                    const Text(
                      'Model',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _modelController,
                      decoration: InputDecoration(
                        hintText: 'e.g., UN55RU7100',
                        prefixIcon: const Icon(Icons.info_outline),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter the model';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            // Bottom Buttons
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300,
                    blurRadius: 4,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _cancel,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: const BorderSide(color: Colors.grey),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _saveDevice,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Save',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
