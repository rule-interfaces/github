import Coder_Macros
public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileCommit: Hashable, Sendable, JSON.Coded {
        public var commit: GitHub.FileCommit.Commit
        public var content: GitHub.FileCommit.Content?

        public init(commit: GitHub.FileCommit.Commit, content: GitHub.FileCommit.Content? = nil) {
            self.commit = commit
            self.content = content
        }
    }
}

extension GitHub.FileCommit.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Swift.String?
        public var git: Swift.String?
        public var html: Swift.String?

        public init(self _self: Swift.String? = nil, git: Swift.String? = nil, html: Swift.String? = nil) {
            self.`self` = _self
            self.git = git
            self.html = html
        }
    }
}

extension GitHub.FileCommit.Commit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Author: Hashable, Sendable, JSON.Coded {
        public var date: Swift.String?
        public var name: Swift.String?
        public var email: Swift.String?

        public init(date: Swift.String? = nil, name: Swift.String? = nil, email: Swift.String? = nil) {
            self.date = date
            self.name = name
            self.email = email
        }
    }
}

extension GitHub.FileCommit.Commit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Committer: Hashable, Sendable, JSON.Coded {
        public var date: Swift.String?
        public var name: Swift.String?
        public var email: Swift.String?

        public init(date: Swift.String? = nil, name: Swift.String? = nil, email: Swift.String? = nil) {
            self.date = date
            self.name = name
            self.email = email
        }
    }
}

extension GitHub.FileCommit.Commit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tree: Hashable, Sendable, JSON.Coded {
        public var url: Swift.String?
        public var sha: Swift.String?

        public init(url: Swift.String? = nil, sha: Swift.String? = nil) {
            self.url = url
            self.sha = sha
        }
    }
}

extension GitHub.FileCommit.Commit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parents: Hashable, Sendable, JSON.Coded {
        public var url: Swift.String?
        public var htmlUrl: Swift.String?
        public var sha: Swift.String?

        public init(url: Swift.String? = nil, htmlUrl: Swift.String? = nil, sha: Swift.String? = nil) {
            self.url = url
            self.htmlUrl = htmlUrl
            self.sha = sha
        }
    }
}

extension GitHub.FileCommit.Commit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verification: Hashable, Sendable, JSON.Coded {
        public var verified: Bool?
        public var reason: Swift.String?
        public var signature: Swift.String?
        public var payload: Swift.String?
        public var verifiedAt: Swift.String?

        public init(verified: Bool? = nil, reason: Swift.String? = nil, signature: Swift.String? = nil, payload: Swift.String? = nil, verifiedAt: Swift.String? = nil) {
            self.verified = verified
            self.reason = reason
            self.signature = signature
            self.payload = payload
            self.verifiedAt = verifiedAt
        }
    }
}

extension GitHub.FileCommit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var path: Swift.String?
        public var sha: Swift.String?
        public var size: Int64?
        public var url: Swift.String?
        public var htmlUrl: Swift.String?
        public var gitUrl: Swift.String?
        public var downloadUrl: Swift.String?
        public var type: Swift.String?
        @Named("_links")
        public var links: GitHub.FileCommit.Content.Links?

        public init(
            name: Swift.String? = nil,
            path: Swift.String? = nil,
            sha: Swift.String? = nil,
            size: Int64? = nil,
            url: Swift.String? = nil,
            htmlUrl: Swift.String? = nil,
            gitUrl: Swift.String? = nil,
            downloadUrl: Swift.String? = nil,
            type: Swift.String? = nil,
            links: GitHub.FileCommit.Content.Links? = nil
        ) {
            self.name = name
            self.path = path
            self.sha = sha
            self.size = size
            self.url = url
            self.htmlUrl = htmlUrl
            self.gitUrl = gitUrl
            self.downloadUrl = downloadUrl
            self.type = type
            self.links = links
        }
    }
}

extension GitHub.FileCommit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commit: Hashable, Sendable, JSON.Coded {
        public var sha: Swift.String?
        public var nodeId: Swift.String?
        public var url: Swift.String?
        public var htmlUrl: Swift.String?
        public var author: GitHub.FileCommit.Commit.Author?
        public var committer: GitHub.FileCommit.Commit.Committer?
        public var message: Swift.String?
        public var tree: GitHub.FileCommit.Commit.Tree?
        public var parents: [GitHub.FileCommit.Commit.Parents]?
        public var verification: GitHub.FileCommit.Commit.Verification?

        public init(
            sha: Swift.String? = nil,
            nodeId: Swift.String? = nil,
            url: Swift.String? = nil,
            htmlUrl: Swift.String? = nil,
            author: GitHub.FileCommit.Commit.Author? = nil,
            committer: GitHub.FileCommit.Commit.Committer? = nil,
            message: Swift.String? = nil,
            tree: GitHub.FileCommit.Commit.Tree? = nil,
            parents: [GitHub.FileCommit.Commit.Parents]? = nil,
            verification: GitHub.FileCommit.Commit.Verification? = nil
        ) {
            self.sha = sha
            self.nodeId = nodeId
            self.url = url
            self.htmlUrl = htmlUrl
            self.author = author
            self.committer = committer
            self.message = message
            self.tree = tree
            self.parents = parents
            self.verification = verification
        }
    }
}
