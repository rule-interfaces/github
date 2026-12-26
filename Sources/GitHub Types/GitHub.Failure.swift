public import GitHub
public import IETF_RFC_9110

extension GitHub {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(GitHub.BasicError?, IETF.RFC.`9110`.Status)
        case forbidden(Denial)
        case query([Problem])
        case unreachable
        case unreadable
        case unprintable
    }
}
