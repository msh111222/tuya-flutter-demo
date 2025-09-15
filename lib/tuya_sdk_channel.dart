import 'package:flutter/services.dart';

/// Flutter与原生涂鸦SDK通信的通道类
class TuyaSdkChannel {
  /// 通信通道名称（必须和Android原生侧完全一致，别改！）
  static const _methodChannel = MethodChannel('com.tuya.flutter/sdk_bridge');

  /// 初始化涂鸦SDK（对接物联网服务器的核心方法）
  /// [appKey]：从涂鸦开发者平台获取的AppKey
  /// [appSecret]：从涂鸦开发者平台获取的AppSecret
  /// 返回值：true=初始化成功（对接服务器成功），false=失败
  static Future<bool> initTuyaSdk({
    required String appKey,
    required String appSecret,
  }) async {
    try {
      // 给原生侧发指令：调用“initTuyaSdk”方法，传AppKey和AppSecret
      final result = await _methodChannel.invokeMethod<bool>(
        'initTuyaSdk',
        {'appKey': appKey, 'appSecret': appSecret},
      );
      return result ?? false; // 原生返回null时，默认返回false
    } on PlatformException catch (e) {
      // 捕获通信异常，只打印不复杂处理
      print('SDK初始化异常：${e.code} - ${e.message}');
      return false;
    }
  }
}