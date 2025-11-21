import 'package:easacc_task/services/device_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _urlCtrl = TextEditingController();
  String? selectedDevice;
  bool _loadingSave = false;

  @override
  void initState() {
    super.initState();
    _loadUrl();
    final deviceService = Provider.of<DeviceService>(context, listen: false);
    deviceService.init(); // try to init wifi name
  }

  Future<void> _loadUrl() async {
    final prefs = await SharedPreferences.getInstance();
    _urlCtrl.text = prefs.getString('saved_url') ?? 'https://example.com';
  }

  Future<void> _saveUrl() async {
    setState(() => _loadingSave = true);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('saved_url', _urlCtrl.text.trim());
    setState(() => _loadingSave = false);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('URL saved')));
  }

  @override
  Widget build(BuildContext context) {
    final deviceService = Provider.of<DeviceService>(context);
    final wifi = deviceService.currentWifiSSID ?? 'Unknown Wi-Fi';
    final devices = deviceService.foundDevices;

    return Scaffold(
      appBar: AppBar(title: Text('Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // URL input
            Align(alignment: Alignment.centerLeft, child: Text('Website URL', style: TextStyle(fontWeight: FontWeight.w600))),
            SizedBox(height: 8),
            Row(children: [
              Expanded(
                child: TextField(
                  controller: _urlCtrl,
                  decoration: InputDecoration(hintText: 'https://example.com', border: OutlineInputBorder(), contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14)),
                ),
              ),
              SizedBox(width: 8),
              ElevatedButton(
                onPressed: _loadingSave ? null : _saveUrl,
                child: _loadingSave ? SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)) : Text('حفظ'),
              )
            ]),
            SizedBox(height: 20),

            // Devices
            Align(alignment: Alignment.centerLeft, child: Text('Available devices', style: TextStyle(fontWeight: FontWeight.w600))),
            SizedBox(height: 8),

            // show wifi as option
            DropdownButtonFormField<String>(
              value: selectedDevice,
              hint: Text(devices.isEmpty ? wifi : "Select device"),
              items: [
                DropdownMenuItem(value: wifi, child: Text('Wi-Fi: $wifi')),
                ...devices.map((d) => DropdownMenuItem<String>(
                  value:d.remoteId.str, // النوع String
                  child: Text(d.platformName.isEmpty ? d.remoteId.id : d.platformName),
                )),
              ],
              onChanged: (v) => setState(() => selectedDevice = v),
            ),

            SizedBox(height: 12),
            Row(children: [
              ElevatedButton.icon(
                onPressed: () => deviceService.startScan(),
                icon: Icon(Icons.refresh),
                label: Text('Search'),
              ),
              SizedBox(width: 12),
              OutlinedButton(
                onPressed: () => deviceService.stopScan(),
                child: Text('Stop'),
              )
            ]),

            Spacer(),

            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/webview'),
              child: Text('Open Website'),
              style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 48)),
            ),
            SizedBox(height: 12),
            TextButton(
              onPressed: () async {
                final prefs = await SharedPreferences.getInstance();
                await prefs.remove('saved_url');
                _urlCtrl.clear();
              },
              child: Text('Delete URL', style: TextStyle(color: Colors.red)),
            )
          ],
        ),
      ),
    );
  }
}
