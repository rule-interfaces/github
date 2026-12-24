extension GitHub.API.Issue {
    @frozen public enum State: String, Equatable, Hashable, Sendable {
        case open
        case closed
    }
}

extension GitHub.API.Issue.State: CustomStringConvertible {
    public var description: String { self.rawValue }
}

extension GitHub.API.Issue.State: LosslessStringConvertible {
    public init?(_ description: String) {
        self.init(rawValue: description)
    }
}
