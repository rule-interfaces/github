public import IETF_RFC_9110

extension GitHub.API {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(GitHub.API.Message?, IETF.RFC.`9110`.Status)
        case forbidden(GitHub.API.OAuth.Exchange.Error)
        case query([GitHub.API.Message])
        case unreachable
        case unreadable
        case unprintable
    }
}
