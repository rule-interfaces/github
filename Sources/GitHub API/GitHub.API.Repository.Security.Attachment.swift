extension GitHub.API.Repository.Security {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Attachment: Equatable, Hashable, Sendable {
        public let state: State
        public let configuration: Configuration

        public init(state: State, configuration: Configuration) {
            self.state = state
            self.configuration = configuration
        }
    }
}
