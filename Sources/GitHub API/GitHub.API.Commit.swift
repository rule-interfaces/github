public import Git
public import IETF_RFC_3339
public import Tagged

extension GitHub.API {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Commit: Equatable, Hashable, Sendable {
        public let sha: Git.Object.ID
        public let node: String
        public let parents: [String]
        public let message: String
        public let author: String
        public let committed: IETF.RFC.`3339`.DateTime

        public init(
            sha: Git.Object.ID,
            node: String,
            parents: [String],
            message: String,
            author: String,
            committed: IETF.RFC.`3339`.DateTime
        ) {
            self.sha = sha
            self.node = node
            self.parents = parents
            self.message = message
            self.author = author
            self.committed = committed
        }
    }
}

extension GitHub.API.Commit {
    public typealias Reference = Tagged<GitHub.API.Commit, String>
}
