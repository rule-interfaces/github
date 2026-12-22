extension GitHub.Issue.Listing {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Entry: Equatable, Hashable, Sendable {
        public let number: GitHub.Issue.Number
        public let title: String
        public let body: String
        public let state: GitHub.Issue.State
        public let pull: Bool
        public let labels: [String]

        public init(number: GitHub.Issue.Number, title: String, body: String, state: GitHub.Issue.State, pull: Bool = false, labels: [String] = []) {
            self.number = number
            self.title = title
            self.body = body
            self.state = state
            self.pull = pull
            self.labels = labels
        }
    }
}
