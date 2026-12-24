extension GitHub.API.Commit {
    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    public struct Authors: Equatable, Hashable, Sendable {
        public let nodes: [String]

        public init?(nodes: [String]) {
            guard (1...GitHub.API.Page.Size.maximum.count).contains(nodes.count) else { return nil }
            self.nodes = nodes
        }
    }
}

extension GitHub.API.Commit.Authors {
    public init?(_ commits: [GitHub.API.Commit]) {
        self.init(nodes: commits.map(\.node))
    }
}
