public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitignoreTemplate: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var source: Swift.String

        public init(name: Swift.String, source: Swift.String) {
            self.name = name
            self.source = source
        }
    }
}

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NullableLicenseSimple: Hashable, Sendable, JSON.Coded {
        public var key: Swift.String
        public var name: Swift.String
        public var nodeId: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var spdxId: Swift.String?
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            key: Swift.String,
            name: Swift.String,
            nodeId: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            spdxId: Swift.String? = nil,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.key = key
            self.name = name
            self.nodeId = nodeId
            self.url = url
            self.spdxId = spdxId
            self.htmlUrl = htmlUrl
        }
    }
}
