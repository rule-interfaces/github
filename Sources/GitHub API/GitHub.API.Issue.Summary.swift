public import Tagged

extension GitHub.API.Issue {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Summary: Equatable, Hashable, Sendable {
        public let number: GitHub.API.Issue.Number
        public let nodeID: String
        public let title: String
        public let state: GitHub.API.Issue.State

        public init(number: GitHub.API.Issue.Number, nodeID: String, title: String, state: GitHub.API.Issue.State) {
            self.number = number
            self.nodeID = nodeID
            self.title = title
            self.state = state
        }
    }
}
