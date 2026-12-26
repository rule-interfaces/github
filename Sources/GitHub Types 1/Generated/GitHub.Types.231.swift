public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestStack: Hashable, Sendable, JSON.Coded {
        public var base: GitHub.PullRequestStack.Base
        public var size: Int64?
        public var position: Int64?
        public var id: Int64?
        public var number: Int64?

        public init(base: GitHub.PullRequestStack.Base, size: Int64? = nil, position: Int64? = nil, id: Int64? = nil, number: Int64? = nil) {
            self.base = base
            self.size = size
            self.position = position
            self.id = id
            self.number = number
        }
    }
}

extension GitHub.PullRequestStack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var ref: Swift.String
        public var sha: Swift.String

        public init(ref: Swift.String, sha: Swift.String) {
            self.ref = ref
            self.sha = sha
        }
    }
}
