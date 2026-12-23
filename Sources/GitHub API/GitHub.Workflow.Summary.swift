public import Git
extension GitHub.Workflow {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Summary: Equatable, Hashable, Sendable {
        public let id: GitHub.Workflow.ID
        public let name: String
        public let path: Git.Path
        public let state: String

        public init(id: GitHub.Workflow.ID, name: String, path: Git.Path, state: String) {
            self.id = id
            self.name = name
            self.path = path
            self.state = state
        }
    }
}
