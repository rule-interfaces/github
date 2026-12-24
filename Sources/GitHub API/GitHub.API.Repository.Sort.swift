extension GitHub.API.Repository {
    // UNFROZEN: GitHub may add values to this list.
    public enum Sort: String, Equatable, Hashable, Sendable {
        case created
        case updated
        case pushed
        case fullName = "full_name"
    }
}

extension GitHub.API.Repository.Sort: CustomStringConvertible {
    public var description: String { self.rawValue }
}

extension GitHub.API.Repository.Sort: LosslessStringConvertible {
    public init?(_ description: String) {
        self.init(rawValue: description)
    }
}
