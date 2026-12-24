extension GitHub.API.Repository {
    // UNFROZEN: GitHub may add values to this list.
    public enum Visibility: String, Equatable, Hashable, Sendable {
        case `public`
        case `private`
        case `internal`
    }
}

extension GitHub.API.Repository.Visibility: CustomStringConvertible {
    public var description: String { self.rawValue }
}

extension GitHub.API.Repository.Visibility: LosslessStringConvertible {
    public init?(_ description: String) {
        self.init(rawValue: description)
    }
}
