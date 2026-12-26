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
    public struct OrgHook: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var pingUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var name: Swift.String
        public var events: [Swift.String]
        public var active: Bool
        public var config: GitHub.OrgHook.Config
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var type: Swift.String
        public var deliveriesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            id: Int64,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            pingUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            name: Swift.String,
            events: [Swift.String],
            active: Bool,
            config: GitHub.OrgHook.Config,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: Swift.String,
            deliveriesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.id = id
            self.url = url
            self.pingUrl = pingUrl
            self.name = name
            self.events = events
            self.active = active
            self.config = config
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.type = type
            self.deliveriesUrl = deliveriesUrl
        }
    }
}

extension GitHub.OrgHook {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var url: Swift.String?
        public var insecureSsl: Swift.String?
        public var contentType: Swift.String?
        public var secret: Swift.String?

        public init(url: Swift.String? = nil, insecureSsl: Swift.String? = nil, contentType: Swift.String? = nil, secret: Swift.String? = nil) {
            self.url = url
            self.insecureSsl = insecureSsl
            self.contentType = contentType
            self.secret = secret
        }
    }
}
