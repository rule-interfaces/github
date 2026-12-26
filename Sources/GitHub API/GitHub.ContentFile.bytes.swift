public import Byte
import IETF_RFC_4648

extension GitHub.ContentFile {
    public var bytes: [Byte]? {
        guard encoding == "base64" else { return nil }
        return IETF.RFC.`4648`.Base64.decode(content, strictness: .lenient)
    }
}
