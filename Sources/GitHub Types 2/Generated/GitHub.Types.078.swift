public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commit: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var sha: Swift.String
        public var nodeId: Swift.String
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var commentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var commit: GitHub.Commit.CommitValue
        public var parents: [GitHub.Commit.Parents]
        public var author: GitHub.Commit.Author?
        public var committer: GitHub.Commit.Committer?
        public var stats: GitHub.Commit.Stats?
        public var files: [GitHub.DiffEntry]?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            sha: Swift.String,
            nodeId: Swift.String,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            commentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            commit: GitHub.Commit.CommitValue,
            parents: [GitHub.Commit.Parents],
            author: GitHub.Commit.Author? = nil,
            committer: GitHub.Commit.Committer? = nil,
            stats: GitHub.Commit.Stats? = nil,
            files: [GitHub.DiffEntry]? = nil
        ) {
            self.url = url
            self.sha = sha
            self.nodeId = nodeId
            self.htmlUrl = htmlUrl
            self.commentsUrl = commentsUrl
            self.commit = commit
            self.parents = parents
            self.author = author
            self.committer = committer
            self.stats = stats
            self.files = files
        }
    }
}

extension GitHub.Commit.CommitValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tree: Hashable, Sendable, JSON.Coded {
        public var sha: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(sha: Swift.String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.sha = sha
            self.url = url
        }
    }
}

extension GitHub.Commit.Author {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject
                    && GitHub.has(
                        json,
                        [
                            "avatar_url",
                            "events_url",
                            "followers_url",
                            "following_url",
                            "gists_url",
                            "html_url",
                            "id",
                            "node_id",
                            "login",
                            "organizations_url",
                            "received_events_url",
                            "repos_url",
                            "site_admin",
                            "starred_url",
                            "subscriptions_url",
                            "type",
                            "url",
                        ]
                    )
                {
                    return .simpleUser(try GitHub.SimpleUser.coder.parse(json: json))
                }
                if json.isObject { return .emptyObject(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .simpleUser(let value): try GitHub.SimpleUser.coder.json(value)
                case .emptyObject(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.Commit.Committer {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject
                    && GitHub.has(
                        json,
                        [
                            "avatar_url",
                            "events_url",
                            "followers_url",
                            "following_url",
                            "gists_url",
                            "html_url",
                            "id",
                            "node_id",
                            "login",
                            "organizations_url",
                            "received_events_url",
                            "repos_url",
                            "site_admin",
                            "starred_url",
                            "subscriptions_url",
                            "type",
                            "url",
                        ]
                    )
                {
                    return .simpleUser(try GitHub.SimpleUser.coder.parse(json: json))
                }
                if json.isObject { return .emptyObject(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .simpleUser(let value): try GitHub.SimpleUser.coder.json(value)
                case .emptyObject(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.Commit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitValue: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var message: Swift.String
        public var commentCount: Int64
        public var tree: GitHub.Commit.CommitValue.Tree
        public var author: GitHub.NullableGitUser?
        public var committer: GitHub.NullableGitUser?
        public var verification: GitHub.Verification?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            message: Swift.String,
            commentCount: Int64,
            tree: GitHub.Commit.CommitValue.Tree,
            author: GitHub.NullableGitUser? = nil,
            committer: GitHub.NullableGitUser? = nil,
            verification: GitHub.Verification? = nil
        ) {
            self.url = url
            self.message = message
            self.commentCount = commentCount
            self.tree = tree
            self.author = author
            self.committer = committer
            self.verification = verification
        }
    }
}

extension GitHub.Commit {
    public enum Author: Hashable, Sendable, JSON.Coded {
        indirect case simpleUser(GitHub.SimpleUser)
        indirect case emptyObject(JSON)
        case other(JSON)
    }
}

extension GitHub.Commit {
    public enum Committer: Hashable, Sendable, JSON.Coded {
        indirect case simpleUser(GitHub.SimpleUser)
        indirect case emptyObject(JSON)
        case other(JSON)
    }
}

extension GitHub.Commit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parents: Hashable, Sendable, JSON.Coded {
        public var sha: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(sha: Swift.String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.sha = sha
            self.url = url
            self.htmlUrl = htmlUrl
        }
    }
}

extension GitHub.Commit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stats: Hashable, Sendable, JSON.Coded {
        public var additions: Int64?
        public var deletions: Int64?
        public var total: Int64?

        public init(additions: Int64? = nil, deletions: Int64? = nil, total: Int64? = nil) {
            self.additions = additions
            self.deletions = deletions
            self.total = total
        }
    }
}
