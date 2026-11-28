// Decodes base64 `data:` image sources in-process. Their bytes come from the
// app itself, so they never reach the network or Coil's disk cache: images an
// app holds only in memory stay in memory.

package rs.whisker.elements.image

internal object DataUrl {
    /** Whether `value` is a `data:` URL (case-insensitive scheme). */
    fun isDataUrl(value: String): Boolean = value.regionMatches(0, "data:", 0, 5, ignoreCase = true)

    /** The bytes of a base64 `data:` URL, or null for any other form. */
    fun decode(value: String): ByteArray? {
        if (!isDataUrl(value)) return null
        val comma = value.indexOf(',')
        if (comma < 0) return null
        if (!value.substring(5, comma).lowercase().endsWith(";base64")) return null
        return runCatching { android.util.Base64.decode(value.substring(comma + 1), android.util.Base64.DEFAULT) }.getOrNull()
    }
}
