package com.postmark.memory.postmark

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.ClipData
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import androidx.core.content.FileProvider
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.File

/** Opens Instagram with one picture, as a story or as a post. */
class InstagramShare(private val activity: Activity) : MethodChannel.MethodCallHandler {
    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "installed" -> result.success(installed())
            "story" -> open(result) { story(picture(call), call.argument<String>("appId")!!) }
            "post" -> open(result) { post(picture(call)) }
            else -> result.notImplemented()
        }
    }

    private fun installed() = try {
        activity.packageManager.getApplicationInfo(INSTAGRAM, 0).enabled
    } catch (_: PackageManager.NameNotFoundException) {
        false
    }

    private fun picture(call: MethodCall): Uri =
        FileProvider.getUriForFile(activity, "${activity.packageName}.share", File(call.argument<String>("path")!!))

    private fun story(picture: Uri, appId: String) = Intent("com.instagram.share.ADD_TO_STORY")
        .setDataAndType(picture, JPEG)
        .putExtra("source_application", appId)

    private fun post(picture: Uri) = Intent(Intent.ACTION_SEND)
        .setType(JPEG)
        .putExtra(Intent.EXTRA_STREAM, picture)
        .apply { clipData = ClipData.newRawUri(null, picture) }

    private fun open(result: MethodChannel.Result, intent: () -> Intent) {
        try {
            activity.startActivity(
                intent().setPackage(INSTAGRAM).addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION),
            )
            result.success(null)
        } catch (e: ActivityNotFoundException) {
            result.error("refused", e.message, null)
        } catch (e: SecurityException) {
            result.error("refused", e.message, null)
        } catch (e: IllegalArgumentException) {
            result.error("refused", e.message, null)
        }
    }

    private companion object {
        const val INSTAGRAM = "com.instagram.android"
        const val JPEG = "image/jpeg"
    }
}
