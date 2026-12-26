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
    public struct Enterprise: Hashable, Sendable, JSON.Coded {
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var id: Int64
        public var nodeId: Swift.String
        public var name: Swift.String
        public var slug: Swift.String
        public var avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var description: Swift.String?
        public var websiteUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            id: Int64,
            nodeId: Swift.String,
            name: Swift.String,
            slug: Swift.String,
            avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            description: Swift.String? = nil,
            websiteUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.htmlUrl = htmlUrl
            self.id = id
            self.nodeId = nodeId
            self.name = name
            self.slug = slug
            self.avatarUrl = avatarUrl
            self.description = description
            self.websiteUrl = websiteUrl
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
