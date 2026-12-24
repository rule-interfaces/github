extension GitHub.API.Traffic {
    // UNFROZEN: GitHub may add values to this list.
    public enum Interval: String, Equatable, Hashable, Sendable {
        case day
        case week
    }
}

extension GitHub.API.Traffic.Interval: LosslessStringConvertible {
    public init?(_ description: String) {
        self.init(rawValue: description)
    }
}

extension GitHub.API.Traffic.Interval: CustomStringConvertible {
    public var description: String { rawValue }
}
