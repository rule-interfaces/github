public import Coder
public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GistSimple: Hashable, Sendable, JSON.Coded {
        public var forks: [GitHub.GistSimple.Forks]?
        public var history: [GitHub.GistHistory]?
        public var forkOf: GitHub.GistSimple.ForkOf?
        public var url: Swift.String?
        public var forksUrl: Swift.String?
        public var commitsUrl: Swift.String?
        public var id: Swift.String?
        public var nodeId: Swift.String?
        public var gitPullUrl: Swift.String?
        public var gitPushUrl: Swift.String?
        public var htmlUrl: Swift.String?
        public var files: [Swift.String: GitHub.GistSimple.Files]?
        public var `public`: Bool?
        public var createdAt: Swift.String?
        public var updatedAt: Swift.String?
        public var description: Swift.String?
        public var comments: Int64?
        public var commentsEnabled: Bool?
        public var user: Swift.String?
        public var commentsUrl: Swift.String?
        public var owner: GitHub.SimpleUser?
        public var truncated: Bool?

        public init(
            forks: [GitHub.GistSimple.Forks]? = nil,
            history: [GitHub.GistHistory]? = nil,
            forkOf: GitHub.GistSimple.ForkOf? = nil,
            url: Swift.String? = nil,
            forksUrl: Swift.String? = nil,
            commitsUrl: Swift.String? = nil,
            id: Swift.String? = nil,
            nodeId: Swift.String? = nil,
            gitPullUrl: Swift.String? = nil,
            gitPushUrl: Swift.String? = nil,
            htmlUrl: Swift.String? = nil,
            files: [Swift.String: GitHub.GistSimple.Files]? = nil,
            public: Bool? = nil,
            createdAt: Swift.String? = nil,
            updatedAt: Swift.String? = nil,
            description: Swift.String? = nil,
            comments: Int64? = nil,
            commentsEnabled: Bool? = nil,
            user: Swift.String? = nil,
            commentsUrl: Swift.String? = nil,
            owner: GitHub.SimpleUser? = nil,
            truncated: Bool? = nil
        ) {
            self.forks = forks
            self.history = history
            self.forkOf = forkOf
            self.url = url
            self.forksUrl = forksUrl
            self.commitsUrl = commitsUrl
            self.id = id
            self.nodeId = nodeId
            self.gitPullUrl = gitPullUrl
            self.gitPushUrl = gitPushUrl
            self.htmlUrl = htmlUrl
            self.files = files
            self.`public` = `public`
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.comments = comments
            self.commentsEnabled = commentsEnabled
            self.user = user
            self.commentsUrl = commentsUrl
            self.owner = owner
            self.truncated = truncated
        }
    }
}

extension GitHub.GistSimple.ForkOf {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Files: Hashable, Sendable, JSON.Coded {
        public var filename: Swift.String?
        public var type: Swift.String?
        public var language: Swift.String?
        public var rawUrl: Swift.String?
        public var size: Int64?

        public init(filename: Swift.String? = nil, type: Swift.String? = nil, language: Swift.String? = nil, rawUrl: Swift.String? = nil, size: Int64? = nil) {
            self.filename = filename
            self.type = type
            self.language = language
            self.rawUrl = rawUrl
            self.size = size
        }
    }
}

extension GitHub.GistSimple {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Forks: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var user: GitHub.PublicUser?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Swift.String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            user: GitHub.PublicUser? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.url = url
            self.user = user
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension GitHub.GistSimple {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForkOf: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var forksUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var commitsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var id: Swift.String
        public var nodeId: Swift.String
        public var gitPullUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var gitPushUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var files: [Swift.String: GitHub.GistSimple.ForkOf.Files]
        public var `public`: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var comments: Int64
        public var commentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var description: Swift.String?
        public var commentsEnabled: Bool?
        public var user: GitHub.NullableSimpleUser?
        public var owner: GitHub.NullableSimpleUser?
        public var truncated: Bool?
        public var forks: [JSON]?
        public var history: [JSON]?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            forksUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            commitsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            id: Swift.String,
            nodeId: Swift.String,
            gitPullUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            gitPushUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            files: [Swift.String: GitHub.GistSimple.ForkOf.Files],
            public: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            comments: Int64,
            commentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            description: Swift.String? = nil,
            commentsEnabled: Bool? = nil,
            user: GitHub.NullableSimpleUser? = nil,
            owner: GitHub.NullableSimpleUser? = nil,
            truncated: Bool? = nil,
            forks: [JSON]? = nil,
            history: [JSON]? = nil
        ) {
            self.url = url
            self.forksUrl = forksUrl
            self.commitsUrl = commitsUrl
            self.id = id
            self.nodeId = nodeId
            self.gitPullUrl = gitPullUrl
            self.gitPushUrl = gitPushUrl
            self.htmlUrl = htmlUrl
            self.files = files
            self.`public` = `public`
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.comments = comments
            self.commentsUrl = commentsUrl
            self.description = description
            self.commentsEnabled = commentsEnabled
            self.user = user
            self.owner = owner
            self.truncated = truncated
            self.forks = forks
            self.history = history
        }
    }
}

extension GitHub.GistSimple {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Files: Hashable, Sendable, JSON.Coded {
        public var filename: Swift.String?
        public var type: Swift.String?
        public var language: Swift.String?
        public var rawUrl: Swift.String?
        public var size: Int64?
        public var truncated: Bool?
        public var content: Swift.String?
        public var encoding: Swift.String?

        public init(
            filename: Swift.String? = nil,
            type: Swift.String? = nil,
            language: Swift.String? = nil,
            rawUrl: Swift.String? = nil,
            size: Int64? = nil,
            truncated: Bool? = nil,
            content: Swift.String? = nil,
            encoding: Swift.String? = nil
        ) {
            self.filename = filename
            self.type = type
            self.language = language
            self.rawUrl = rawUrl
            self.size = size
            self.truncated = truncated
            self.content = content
            self.encoding = encoding
        }
    }
}
