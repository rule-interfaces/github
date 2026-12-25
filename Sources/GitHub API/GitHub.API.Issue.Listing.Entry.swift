extension GitHub.API.Issue.Listing {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Entry: Equatable, Hashable, Sendable {
        public let number: GitHub.API.Issue.Number
        public let title: String
        public let body: String
        public let state: GitHub.API.Issue.State
        public let pull: Bool
        public let labels: [String]
        public let author: GitHub.API.User.Login?

        public init(
            number: GitHub.API.Issue.Number,
            title: String,
            body: String,
            state: GitHub.API.Issue.State,
            pull: Bool = false,
            labels: [String] = [],
            author: GitHub.API.User.Login? = nil
        ) {
            self.number = number
            self.title = title
            self.body = body
            self.state = state
            self.pull = pull
            self.labels = labels
            self.author = author
        }
    }
}
