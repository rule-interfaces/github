import Product_Macro

extension GitHub.API.Repository {
    // UNFROZEN: a GitHub API request; GitHub may take more fields.
    @Memberwise
    public struct Fork: Hashable, Sendable {
        public let organization: GitHub.API.Organization.Name
        public let name: Name
        public let isDefaultBranchOnly: Bool
    }
}
