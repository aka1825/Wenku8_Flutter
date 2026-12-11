package org.mewx.wenku8_flutter

import android.app.Activity
import android.net.Uri
import io.flutter.embedding.engine.plugins.FlutterPlugin
import java.io.File

// Stubs added to restore compilation; these features are not implemented.
internal const val MAX_ARCHIVE: Long = 512L * 1024L * 1024L

class LanDiscoveryPlugin : FlutterPlugin {
    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {}
    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {}
}

class CustomSpeechConfigPlugin : FlutterPlugin {
    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {}
    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {}
}

class ListeningEnhancementPlugin : FlutterPlugin {
    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {}
    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {}
}

class LanReadingConfigPlugin : FlutterPlugin {
    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {}
    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {}
}

internal class BookFolderScanner(private val activity: Activity) {
    fun canReadAll(): Boolean = false
    fun selectAll(): Any? = null
    fun info(): Any? = null
    fun setAutomatic(value: Boolean) {}
    fun disconnect() {}
    fun scan(): Any? = null
    fun formats(): Set<String> = emptySet()
    fun setFormats(formats: List<String>) {}
    fun stage(token: String, root: File, copy: (Uri, File, Long) -> Unit): Any? = null
    fun link(token: String, links: BookTextLinks, root: File, copy: (Uri, File, Long) -> Unit): Any? = null
    fun markImported(token: String) {}
    fun finish() {}
    fun select(uri: Uri, flags: Int) {}
}

internal class BookPdfImport(private val activity: Activity, private val root: File) {
    fun read(file: File, name: String): Any? = null
}

internal class BookMarkupImport(private val root: File, private val pdf: (File, String) -> Any?) {
    fun prepare(name: String, input: BookDocumentInput): Any? = null
    fun prepare(name: String, source: File): Any? = null
}

internal class BookArchiveImport(private val root: File) {
    var documents: BookMarkupImport? = null
    fun prepare(name: String, input: BookDocumentInput): Any? = null
    fun prepare(name: String, source: File): Any? = null
    companion object {
        fun supported(display: String): Boolean = false
        fun limit(display: String): Long = 0L
    }
}
