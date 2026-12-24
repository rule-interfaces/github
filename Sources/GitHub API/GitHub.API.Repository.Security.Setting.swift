extension GitHub.API.Repository.Security {
    // UNFROZEN: GitHub may add values to this list.
    public enum Setting: String, CaseIterable, Hashable, Sendable {
        case enabled
        case disabled
        case unset = "not_set"
    }
}
