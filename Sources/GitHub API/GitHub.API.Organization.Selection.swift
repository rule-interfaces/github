extension GitHub.API.Organization {
    // UNFROZEN: GitHub may add values to this list.
    public enum Selection: String, Equatable, Hashable, Sendable {
        case all
        case `public`
        case `private`
        case forks
        case sources
        case member
    }
}

extension GitHub.API.Organization.Selection: CustomStringConvertible {
    public var description: String { self.rawValue }
}

extension GitHub.API.Organization.Selection: LosslessStringConvertible {
    public init?(_ description: String) {
        self.init(rawValue: description)
    }
}
