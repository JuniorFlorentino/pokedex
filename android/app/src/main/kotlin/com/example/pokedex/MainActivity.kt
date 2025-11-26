package com.example.pokedex
import androidx.annotation.NonNull
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity(
    private val CHANNEL = "analytics_channel"
    private lateinit var firebaseAnalytics: FirebaseAnalytics

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        firebaseAnalytics = Firebase.analytics

        override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
            super.configureFlutterEngine(flutterEngine)
            MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
            call, result ->
             when (call.method) {
                "logEvent" -> {
                    val name = call.argument<String>("name") ?: ""
                    val params = call.argument<Map<String, Any>>("params") ?: emptyMap()

                    val bundle = android.os.Bundle().apply {
                        params.forEach { (key, value) ->
                            when (value) {
                                is String -> putString(key, value)
                                is Int -> putInt(key, value)
                                is Double -> putDouble(key, value)
                                is Boolean -> putBoolean(key, value)
                            }
                        }
                    }

                    firebaseAnalytics.logEvent(name, bundle)
                    result.success(null)
                }

                else -> result.notImplemented()
              }
            }
        }

        
    }
)
