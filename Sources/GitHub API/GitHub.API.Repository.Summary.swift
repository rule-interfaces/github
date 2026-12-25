import Product_Macro

extension GitHub.API.Repository {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    @Memberwise
    public struct Summary: Equatable, Hashable, Sendable {
        public let id: ID
        public let name: Name
        public let archived: Bool
        public let disabled: Bool
        public let fork: Bool
        public let visibility: Visibility
    }
}
