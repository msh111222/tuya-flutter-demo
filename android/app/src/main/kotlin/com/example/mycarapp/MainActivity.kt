package com.example.mycarapp

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import com.thingclips.smart.home.sdk.ThingHomeSdk
import android.os.Bundle

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.tuya.flutter/sdk_bridge"

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        // 直接使用AndroidManifest.xml中的配置初始化SDK
        try {
            ThingHomeSdk.init(application)
            println("Tuya SDK initialized successfully from AndroidManifest.xml")
        } catch (e: Exception) {
            println("SDK initialization failed: ${e.message}")
        }
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method == "initTuyaSdk") {
                    // 如果Flutter端调用，直接返回成功（因为已经在onCreate中初始化了）
                    result.success(true)
                } else {
                    result.notImplemented()
                }
            }
    }
}