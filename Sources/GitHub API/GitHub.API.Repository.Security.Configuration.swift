import Product_Macro

extension GitHub.API.Repository.Security {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    @Memberwise
    public struct Configuration: Equatable, Hashable, Sendable {
        public let id: UInt64
        public let name: String
        public let enforcement: String
        public let secretScanning: Setting
        public let privateReporting: Setting
    }
}
