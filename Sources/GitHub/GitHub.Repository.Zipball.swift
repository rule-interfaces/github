public import Byte
public import IETF_RFC_3986

extension GitHub.Repository {
    public enum Zipball: Sendable {}
}

extension GitHub.Repository.Zipball {
    @frozen public enum Answer: Hashable, Sendable {
        case bytes([Byte])
        case moved(IETF.RFC.`3986`.URI)
    }
}
