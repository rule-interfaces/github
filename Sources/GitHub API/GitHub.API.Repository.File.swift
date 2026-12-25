public import Byte

extension GitHub.API.Repository {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct File: Equatable, Hashable, Sendable {
        public let content: [Byte]

        public init(content: [Byte]) {
            self.content = content
        }
    }
}
