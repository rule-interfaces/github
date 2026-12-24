extension GitHub.API.Webhook {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case mismatch
        case unreadable
    }
}
