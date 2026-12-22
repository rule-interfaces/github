public import IETF_RFC_3339

extension GitHub.Installation {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Token: Equatable, Hashable, Sendable {
        public let value: String
        public let expires: IETF.RFC.`3339`.DateTime

        public init(value: String, expires: IETF.RFC.`3339`.DateTime) {
            self.value = value
            self.expires = expires
        }
    }
}
