import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TuyaSdkChannel {
  static const _methodChannel = MethodChannel('com.tuya.flutter/sdk_bridge');
  
  static Future<bool> initTuyaSdk({
    required String appKey,
    required String appSecret,
  }) async {
    try {
      final result = await _methodChannel.invokeMethod<bool>(
        'initTuyaSdk',
        {'appKey': appKey, 'appSecret': appSecret},
      );
      return result ?? false;
    } on PlatformException catch (e) {
      print('SDK initialization error: ${e.code} - ${e.message}');
      return false;
    }
  }
}

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tuya SDK Test',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Tuya SDK Test'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Tuya SDK Integration Test'),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  bool result = await TuyaSdkChannel.initTuyaSdk(
                    appKey: 'vrh8urp8crunfjqamcry',
                    appSecret: 'c7qaeufn9jj3uvqvfuxysvts95ktyph',
                  );
                  // 使用 print 而不是 SnackBar 来避免 ScaffoldMessenger 问题
                  print(result ? 'SDK initialized successfully' : 'SDK initialization failed');
                },
                child: Text('Initialize Tuya SDK'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}