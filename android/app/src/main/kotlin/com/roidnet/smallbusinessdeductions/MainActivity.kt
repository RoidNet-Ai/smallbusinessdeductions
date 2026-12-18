package com.roidnet.smallbusinessdeductions

import android.Manifest
import android.app.AlarmManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugins.googlemobileads.GoogleMobileAdsPlugin

class MainActivity : FlutterActivity() {
    private var permissionResult: MethodChannel.Result? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        flutterEngine.plugins.add(GoogleMobileAdsPlugin())
        super.configureFlutterEngine(flutterEngine)
        GoogleMobileAdsPlugin.registerNativeAdFactory(
            flutterEngine, "listTile", ListTileNativeAdFactory(this)
        )
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "com.roidnet.smallbusinessdeductions/reminders"
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "requestPermission" -> requestNotificationPermission(result)
                "schedule" -> {
                    val items = call.argument<List<Map<String, Any>>>("items")
                        ?: emptyList()
                    cancelReminders()
                    scheduleReminders(items)
                    result.success(null)
                }
                "cancelAll" -> {
                    cancelReminders()
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun requestNotificationPermission(result: MethodChannel.Result) {
        if (Build.VERSION.SDK_INT < 33 ||
            checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) ==
            PackageManager.PERMISSION_GRANTED
        ) {
            result.success(true)
            return
        }
        permissionResult = result
        requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), 4100)
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == 4100) {
            permissionResult?.success(
                grantResults.isNotEmpty() &&
                    grantResults[0] == PackageManager.PERMISSION_GRANTED
            )
            permissionResult = null
        }
    }

    private fun reminderIntent(id: Int, title: String?, body: String?): PendingIntent {
        val intent = Intent(this, ReminderReceiver::class.java).apply {
            putExtra("id", id)
            putExtra("title", title)
            putExtra("body", body)
        }
        return PendingIntent.getBroadcast(
            this, id, intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
    }

    private fun scheduleReminders(items: List<Map<String, Any>>) {
        val alarms = getSystemService(Context.ALARM_SERVICE) as AlarmManager
        for (item in items) {
            val id = (item["id"] as? Number)?.toInt() ?: continue
            val whenMs = (item["when"] as? Number)?.toLong() ?: continue
            if (whenMs <= System.currentTimeMillis()) continue
            // Inexact on purpose: no exact-alarm permission needed for a
            // reminder that fires days before a due date.
            alarms.setAndAllowWhileIdle(
                AlarmManager.RTC_WAKEUP,
                whenMs,
                reminderIntent(id, item["title"] as? String, item["body"] as? String)
            )
        }
    }

    private fun cancelReminders() {
        val alarms = getSystemService(Context.ALARM_SERVICE) as AlarmManager
        for (id in 4100..4120) {
            alarms.cancel(reminderIntent(id, null, null))
        }
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        GoogleMobileAdsPlugin.unregisterNativeAdFactory(flutterEngine, "listTile")
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
