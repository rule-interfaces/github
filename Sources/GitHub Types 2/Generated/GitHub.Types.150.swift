public import Coder
public import GitHub
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimpleCommitStatus: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var state: Swift.String
        public var context: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: Swift.String?
        public var targetUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var required: Bool?
        public var avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            id: Int64,
            nodeId: Swift.String,
            state: Swift.String,
            context: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: Swift.String? = nil,
            targetUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            required: Bool? = nil,
            avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.state = state
            self.context = context
            self.url = url
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.targetUrl = targetUrl
            self.required = required
            self.avatarUrl = avatarUrl
        }
    }
}
