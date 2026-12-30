package com.postmark.memory.postmark

import android.Manifest.permission.CAMERA
import android.content.Context
import android.content.pm.PackageManager
import android.hardware.camera2.CameraCharacteristics
import android.hardware.camera2.CameraManager
import android.os.Build
import android.os.StatFs
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var cameraAnswer: MethodChannel.Result? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "postmark/instagram")
            .setMethodCallHandler(InstagramShare(this))
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "postmark/storage")
            .setMethodCallHandler { call, result ->
                if (call.method == "free") result.success(StatFs(filesDir.path).availableBytes)
                else result.notImplemented()
            }
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "postmark/camera")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "granted" -> result.success(cameraAllowed())
                    "asksAgain" -> result.success(shouldShowRequestPermissionRationale(CAMERA))
                    "request" -> requestCamera(result)
                    "lens" -> result.success(lens(front = call.arguments as Boolean))
                    else -> result.notImplemented()
                }
            }
    }

    private fun cameraAllowed() = checkSelfPermission(CAMERA) == PackageManager.PERMISSION_GRANTED

    private fun requestCamera(result: MethodChannel.Result) {
        if (cameraAllowed()) return result.success(true)
        // Only one question can be open.
        cameraAnswer?.success(false)
        cameraAnswer = result
        requestPermissions(arrayOf(CAMERA), CAMERA_REQUEST)
    }

    override fun onRequestPermissionsResult(requestCode: Int, permissions: Array<out String>, grantResults: IntArray) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode != CAMERA_REQUEST) return
        cameraAnswer?.success(cameraAllowed())
        cameraAnswer = null
    }

    /** The best flash and zoom among the lenses on one side of the phone. */
    private fun lens(front: Boolean): Map<String, Any> {
        val cameras = getSystemService(Context.CAMERA_SERVICE) as CameraManager
        val side = if (front) CameraCharacteristics.LENS_FACING_FRONT else CameraCharacteristics.LENS_FACING_BACK
        val lenses = try {
            cameras.cameraIdList.map(cameras::getCameraCharacteristics)
                .filter { it.get(CameraCharacteristics.LENS_FACING) == side }
        } catch (_: Exception) {
            emptyList()
        }
        return mapOf(
            "flash" to lenses.any { it.get(CameraCharacteristics.FLASH_INFO_AVAILABLE) == true },
            "zoom" to (lenses.maxOfOrNull(::maxZoom) ?: 1f).toDouble(),
        )
    }

    private fun maxZoom(lens: CameraCharacteristics): Float {
        val range =
            if (Build.VERSION.SDK_INT >= 30) lens.get(CameraCharacteristics.CONTROL_ZOOM_RATIO_RANGE) else null
        return range?.upper ?: lens.get(CameraCharacteristics.SCALER_AVAILABLE_MAX_DIGITAL_ZOOM) ?: 1f
    }

    private companion object {
        const val CAMERA_REQUEST = 4101
    }
}
