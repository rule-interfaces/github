extension GitHub.API.Issue {
    @frozen public struct Change: Hashable, Sendable {
        public let state: GitHub.API.Issue.State

        public init(state: GitHub.API.Issue.State) {
            self.state = state
        }
    }
}
