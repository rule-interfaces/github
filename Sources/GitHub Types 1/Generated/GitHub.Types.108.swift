public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchShort: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var commit: GitHub.BranchShort.Commit
        public var protected: Bool

        public init(name: Swift.String, commit: GitHub.BranchShort.Commit, protected: Bool) {
            self.name = name
            self.commit = commit
            self.protected = protected
        }
    }
}

extension GitHub.BranchShort {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commit: Hashable, Sendable, JSON.Coded {
        public var sha: Swift.String
        public var url: Swift.String

        public init(sha: Swift.String, url: Swift.String) {
            self.sha = sha
            self.url = url
        }
    }
}
