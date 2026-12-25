public import Cardinal

extension GitHub.API.Branch {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Comparison: Equatable, Hashable, Sendable {
        public let ahead: Cardinal
        public let behind: Cardinal
        public let files: [File]?

        public init(ahead: Cardinal, behind: Cardinal, files: [File]? = nil) {
            self.ahead = ahead
            self.behind = behind
            self.files = files
        }
    }
}
