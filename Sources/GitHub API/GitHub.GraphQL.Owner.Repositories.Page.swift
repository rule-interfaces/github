public import Cardinal

extension GitHub.GraphQL.Owner.Repositories {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Page: Equatable, Hashable, Sendable {
        public let kind: GitHub.GraphQL.Owner.Kind?
        public let total: Cardinal
        public let entries: [Entry]
        public let next: String?

        public init(kind: GitHub.GraphQL.Owner.Kind?, total: Cardinal, entries: [Entry], next: String?) {
            self.kind = kind
            self.total = total
            self.entries = entries
            self.next = next
        }
    }
}
