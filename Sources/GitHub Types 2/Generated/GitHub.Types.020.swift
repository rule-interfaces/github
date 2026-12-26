public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelectedActions: Hashable, Sendable, JSON.Coded {
        public var githubOwnedAllowed: Bool?
        public var verifiedAllowed: Bool?
        public var patternsAllowed: [Swift.String]?

        public init(githubOwnedAllowed: Bool? = nil, verifiedAllowed: Bool? = nil, patternsAllowed: [Swift.String]? = nil) {
            self.githubOwnedAllowed = githubOwnedAllowed
            self.verifiedAllowed = verifiedAllowed
            self.patternsAllowed = patternsAllowed
        }
    }
}
