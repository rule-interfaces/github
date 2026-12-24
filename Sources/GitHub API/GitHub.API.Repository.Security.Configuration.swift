extension GitHub.API.Repository.Security {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Configuration: Equatable, Hashable, Sendable {
        public let id: UInt64
        public let name: String
        public let enforcement: String
        public let secretScanning: Setting
        public let privateReporting: Setting

        public init(id: UInt64, name: String, enforcement: String, secretScanning: Setting, privateReporting: Setting) {
            self.id = id
            self.name = name
            self.enforcement = enforcement
            self.secretScanning = secretScanning
            self.privateReporting = privateReporting
        }
    }
}
