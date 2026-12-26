public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookConfig: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var contentType: Swift.String?
        public var secret: Swift.String?
        public var insecureSsl: GitHub.WebhookConfigInsecureSsl?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, contentType: Swift.String? = nil, secret: Swift.String? = nil, insecureSsl: GitHub.WebhookConfigInsecureSsl? = nil) {
            self.url = url
            self.contentType = contentType
            self.secret = secret
            self.insecureSsl = insecureSsl
        }
    }
}
