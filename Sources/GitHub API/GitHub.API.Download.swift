public import Byte
public import IETF_RFC_3986

extension GitHub.API {
    @frozen public enum Download: Hashable, Sendable {
        case bytes([Byte])
        case moved(IETF.RFC.`3986`.URI)
    }
}

extension GitHub.API.Download {
    public init(_ bytes: [Byte]?, location: String?) throws(GitHub.Failure) {
        if let bytes {
            self = .bytes(bytes)
            return
        }
        guard let location, location.hasPrefix("https://") else { throw .unreadable }
        do throws(IETF.RFC.`3986`.Error) {
            self = .moved(try IETF.RFC.`3986`.URI(location))
        } catch {
            throw .unreadable
        }
    }

    public init(_ text: String?, location: String?) throws(GitHub.Failure) {
        try self.init(text.map { [Byte](utf8: $0) }, location: location)
    }
}
