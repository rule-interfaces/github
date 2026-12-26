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
    public struct Hook: Hashable, Sendable, JSON.Coded {
        public var type: Swift.String
        public var id: Int64
        public var name: Swift.String
        public var active: Bool
        public var events: [Swift.String]
        public var config: GitHub.WebhookConfig
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var testUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var pingUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var lastResponse: GitHub.HookResponse
        public var deliveriesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            type: Swift.String,
            id: Int64,
            name: Swift.String,
            active: Bool,
            events: [Swift.String],
            config: GitHub.WebhookConfig,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            testUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            pingUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            lastResponse: GitHub.HookResponse,
            deliveriesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.type = type
            self.id = id
            self.name = name
            self.active = active
            self.events = events
            self.config = config
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.url = url
            self.testUrl = testUrl
            self.pingUrl = pingUrl
            self.lastResponse = lastResponse
            self.deliveriesUrl = deliveriesUrl
        }
    }
}
