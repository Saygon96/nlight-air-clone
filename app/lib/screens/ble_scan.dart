import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class BleScanScreen extends StatefulWidget {
  const BleScanScreen({super.key});

  @override
  State<BleScanScreen> createState() => _BleScanScreenState();
}

class _BleScanScreenState extends State<BleScanScreen> {
  List<ScanResult> devices = [];

  @override
  void initState() {
    super.initState();
    FlutterBluePlus.startScan(timeout: const Duration(seconds: 5));
    FlutterBluePlus.scanResults.listen((results) {
      setState(() => devices = results);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dispositivos BLE")),
      body: ListView.builder(
        itemCount: devices.length,
        itemBuilder: (_, i) => ListTile(
          title: Text(devices[i].device.name.isEmpty ? "Sin nombre" : devices[i].device.name),
          subtitle: Text(devices[i].device.id.id),
          trailing: ElevatedButton(
            onPressed: () {
              // Aquí luego añadiremos provisioning
            },
            child: const Text("Conectar"),
          ),
        ),
      ),
    );
  }
}
