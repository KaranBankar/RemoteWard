package com.remoteward.remote_ward

import android.content.ContentValues
import android.os.Build
import android.os.Environment
import android.provider.MediaStore
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

class MainActivity : FlutterFragmentActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method != "saveToDownloads") {
                    result.notImplemented()
                    return@setMethodCallHandler
                }
                val sourcePath = call.argument<String>("sourcePath")
                val relativeDir = call.argument<String>("relativeDir") ?: STORAGE_FOLDER
                val displayName = call.argument<String>("displayName")
                if (sourcePath.isNullOrBlank() || displayName.isNullOrBlank()) {
                    result.error("bad_args", "Missing file details", null)
                    return@setMethodCallHandler
                }
                try {
                    result.success(saveToDownloads(sourcePath, relativeDir, displayName))
                } catch (error: Exception) {
                    result.error("save_failed", error.message, null)
                }
            }
    }

    private fun saveToDownloads(
        sourcePath: String,
        relativeDir: String,
        displayName: String,
    ): Map<String, String> {
        val source = File(sourcePath)
        if (!source.exists()) {
            throw IllegalArgumentException("Source file is missing")
        }
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) {
            throw IllegalStateException("Downloads export needs Android 10 or newer")
        }

        val resolver = applicationContext.contentResolver
        val collection = MediaStore.Downloads.getContentUri(MediaStore.VOLUME_EXTERNAL_PRIMARY)
        val values = ContentValues().apply {
            put(MediaStore.MediaColumns.DISPLAY_NAME, displayName)
            put(MediaStore.MediaColumns.MIME_TYPE, mimeFor(displayName))
            put(
                MediaStore.MediaColumns.RELATIVE_PATH,
                "${Environment.DIRECTORY_DOWNLOADS}/$relativeDir",
            )
            put(MediaStore.MediaColumns.IS_PENDING, 1)
        }
        val uri = resolver.insert(collection, values)
            ?: throw IllegalStateException("Could not create a Downloads entry")

        try {
            resolver.openOutputStream(uri)?.use { output ->
                source.inputStream().use { input -> input.copyTo(output) }
            } ?: throw IllegalStateException("Could not open Downloads for writing")
            val published = ContentValues().apply {
                put(MediaStore.MediaColumns.IS_PENDING, 0)
            }
            resolver.update(uri, published, null, null)
        } catch (error: Exception) {
            resolver.delete(uri, null, null)
            throw error
        }

        source.delete()
        return mapOf(
            "uri" to uri.toString(),
            "label" to "Downloads/$relativeDir/$displayName",
        )
    }

    private fun mimeFor(name: String): String {
        return when (name.substringAfterLast('.', "").lowercase()) {
            "jpg", "jpeg" -> "image/jpeg"
            "png" -> "image/png"
            "webp" -> "image/webp"
            "gif" -> "image/gif"
            "heic" -> "image/heic"
            "mp4" -> "video/mp4"
            "mov" -> "video/quicktime"
            "mkv" -> "video/x-matroska"
            "csv" -> "text/csv"
            else -> "application/octet-stream"
        }
    }

    companion object {
        private const val CHANNEL = "com.remoteward.remote_ward/media_store"
        private const val STORAGE_FOLDER = "RemoteWard"
    }
}
