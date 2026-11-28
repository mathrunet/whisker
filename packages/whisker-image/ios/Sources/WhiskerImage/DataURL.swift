// Decodes base64 `data:` image sources in-process. Their bytes come from the
// app itself, so they never reach the network or Kingfisher's disk cache:
// images an app holds only in memory stay in memory.

import Foundation

enum WhiskerDataURL {
    /// Whether `value` is a `data:` URL (case-insensitive scheme).
    static func isDataURL(_ value: String) -> Bool {
        value.prefix(5).lowercased() == "data:"
    }

    /// The bytes of a base64 `data:` URL, or nil for any other form.
    static func decode(_ value: String) -> Data? {
        guard isDataURL(value), let comma = value.firstIndex(of: ",") else { return nil }
        let metadata = value[value.index(value.startIndex, offsetBy: 5)..<comma].lowercased()
        guard metadata.hasSuffix(";base64") else { return nil }
        let payload = String(value[value.index(after: comma)...])
        return Data(base64Encoded: payload, options: .ignoreUnknownCharacters)
    }
}
