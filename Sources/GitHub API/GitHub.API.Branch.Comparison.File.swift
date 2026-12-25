import Product_Macro

extension GitHub.API.Branch.Comparison {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    @Memberwise
    public struct File: Equatable, Hashable, Sendable {
        public let name: String
        public let previous: String?
    }
}
