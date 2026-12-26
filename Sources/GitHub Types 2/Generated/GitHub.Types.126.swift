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
    public struct CommitCommentEvent: Hashable, Sendable, JSON.Coded {
        public var action: Swift.String
        public var comment: GitHub.CommitCommentEvent.Comment

        public init(action: Swift.String, comment: GitHub.CommitCommentEvent.Comment) {
            self.action = action
            self.comment = comment
        }
    }
}

extension GitHub.CommitCommentEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Comment: Hashable, Sendable, JSON.Coded {
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var id: Int64?
        public var nodeId: Swift.String?
        public var body: Swift.String?
        public var path: Swift.String?
        public var position: Int64?
        public var line: Int64?
        public var commitId: Swift.String?
        public var user: GitHub.NullableSimpleUser?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var reactions: GitHub.ReactionRollup?

        public init(
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            id: Int64? = nil,
            nodeId: Swift.String? = nil,
            body: Swift.String? = nil,
            path: Swift.String? = nil,
            position: Int64? = nil,
            line: Int64? = nil,
            commitId: Swift.String? = nil,
            user: GitHub.NullableSimpleUser? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            reactions: GitHub.ReactionRollup? = nil
        ) {
            self.htmlUrl = htmlUrl
            self.url = url
            self.id = id
            self.nodeId = nodeId
            self.body = body
            self.path = path
            self.position = position
            self.line = line
            self.commitId = commitId
            self.user = user
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.reactions = reactions
        }
    }
}
