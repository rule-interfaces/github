public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct License: Hashable, Sendable, JSON.Coded {
        public var key: Swift.String
        public var name: Swift.String
        public var nodeId: Swift.String
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var description: Swift.String
        public var implementation: Swift.String
        public var permissions: [Swift.String]
        public var conditions: [Swift.String]
        public var limitations: [Swift.String]
        public var body: Swift.String
        public var featured: Bool
        public var spdxId: Swift.String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            key: Swift.String,
            name: Swift.String,
            nodeId: Swift.String,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            description: Swift.String,
            implementation: Swift.String,
            permissions: [Swift.String],
            conditions: [Swift.String],
            limitations: [Swift.String],
            body: Swift.String,
            featured: Bool,
            spdxId: Swift.String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.key = key
            self.name = name
            self.nodeId = nodeId
            self.htmlUrl = htmlUrl
            self.description = description
            self.implementation = implementation
            self.permissions = permissions
            self.conditions = conditions
            self.limitations = limitations
            self.body = body
            self.featured = featured
            self.spdxId = spdxId
            self.url = url
        }
    }
}
