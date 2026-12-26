public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BaseGist: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var forksUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var commitsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var id: Swift.String
        public var nodeId: Swift.String
        public var gitPullUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var gitPushUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var files: [Swift.String: GitHub.BaseGist.Files]
        public var `public`: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var comments: Int64
        public var commentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var description: Swift.String?
        public var commentsEnabled: Bool?
        public var user: GitHub.NullableSimpleUser?
        public var owner: GitHub.SimpleUser?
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
            files: [Swift.String: GitHub.BaseGist.Files],
            public: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            comments: Int64,
            commentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            description: Swift.String? = nil,
            commentsEnabled: Bool? = nil,
            user: GitHub.NullableSimpleUser? = nil,
            owner: GitHub.SimpleUser? = nil,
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

extension GitHub.BaseGist {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Files: Hashable, Sendable, JSON.Coded {
        public var filename: Swift.String?
        public var type: Swift.String?
        public var language: Swift.String?
        public var rawUrl: Swift.String?
        public var size: Int64?
        public var encoding: Swift.String?

        public init(filename: Swift.String? = nil, type: Swift.String? = nil, language: Swift.String? = nil, rawUrl: Swift.String? = nil, size: Int64? = nil, encoding: Swift.String? = nil) {
            self.filename = filename
            self.type = type
            self.language = language
            self.rawUrl = rawUrl
            self.size = size
            self.encoding = encoding
        }
    }
}
