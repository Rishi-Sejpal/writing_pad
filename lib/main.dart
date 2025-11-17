import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: PencilWriter(),
    );
  }
}

class PencilWriter extends StatefulWidget {
  const PencilWriter({super.key});

  @override
  _PencilWriterState createState() => _PencilWriterState();
}

class _PencilWriterState extends State<PencilWriter> {
  static const platform = MethodChannel('com.example.pencil_writer/applePencil');

  String _pencilData = 'No data yet';

  Future<void> _getPencilData() async {
    try {
      final String result = await platform.invokeMethod('getPencilData');
      setState(() {
        _pencilData = result;
      });
    } on PlatformException catch (e) {
      setState(() {
        _pencilData = "Failed to get data: '${e.message}'.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Pencil Writer')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(_pencilData),
            ElevatedButton(
              onPressed: _getPencilData,
              child: Text('Get Pencil Data'),
            ),
          ],
        ),
      ),
    );
  }
}
