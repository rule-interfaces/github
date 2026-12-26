extension GitHub.GraphQL.Commit {
    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    public struct Authors: Equatable, Hashable, Sendable {
        public let nodes: [String]

        public init?(nodes: [String]) {
            guard GitHub.API.Page.Size(rawValue: UInt(nodes.count)) != nil else { return nil }
            self.nodes = nodes
        }
    }
}

extension GitHub.GraphQL.Commit.Authors {
    public init?(_ commits: [GitHub.Commit]) {
        self.init(nodes: commits.map(\.nodeId))
    }
}
