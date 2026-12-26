public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestMinimal: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var number: Int64
        public var url: Swift.String
        public var head: GitHub.PullRequestMinimal.Head
        public var base: GitHub.PullRequestMinimal.Base

        public init(id: Int64, number: Int64, url: Swift.String, head: GitHub.PullRequestMinimal.Head, base: GitHub.PullRequestMinimal.Base) {
            self.id = id
            self.number = number
            self.url = url
            self.head = head
            self.base = base
        }
    }
}

extension GitHub.PullRequestMinimal.Head {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repo: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var url: Swift.String
        public var name: Swift.String

        public init(id: Int64, url: Swift.String, name: Swift.String) {
            self.id = id
            self.url = url
            self.name = name
        }
    }
}

extension GitHub.PullRequestMinimal.Base {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repo: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var url: Swift.String
        public var name: Swift.String

        public init(id: Int64, url: Swift.String, name: Swift.String) {
            self.id = id
            self.url = url
            self.name = name
        }
    }
}

extension GitHub.PullRequestMinimal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Head: Hashable, Sendable, JSON.Coded {
        public var ref: Swift.String
        public var sha: Swift.String
        public var repo: GitHub.PullRequestMinimal.Head.Repo

        public init(ref: Swift.String, sha: Swift.String, repo: GitHub.PullRequestMinimal.Head.Repo) {
            self.ref = ref
            self.sha = sha
            self.repo = repo
        }
    }
}

extension GitHub.PullRequestMinimal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var ref: Swift.String
        public var sha: Swift.String
        public var repo: GitHub.PullRequestMinimal.Base.Repo

        public init(ref: Swift.String, sha: Swift.String, repo: GitHub.PullRequestMinimal.Base.Repo) {
            self.ref = ref
            self.sha = sha
            self.repo = repo
        }
    }
}
