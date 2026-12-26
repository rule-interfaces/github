public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeOfConduct: Hashable, Sendable, JSON.Coded {
        public var key: Swift.String
        public var name: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var body: Swift.String?
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(key: Swift.String, name: Swift.String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, body: Swift.String? = nil, htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.key = key
            self.name = name
            self.url = url
            self.body = body
            self.htmlUrl = htmlUrl
        }
    }
}
