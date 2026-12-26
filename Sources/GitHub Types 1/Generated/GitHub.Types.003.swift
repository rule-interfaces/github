public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HookDelivery: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var guid: Swift.String
        public var deliveredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var redelivery: Bool
        public var duration: Double
        public var status: Swift.String
        public var statusCode: Int64
        public var event: Swift.String
        public var request: GitHub.HookDelivery.Request
        public var response: GitHub.HookDelivery.Response
        public var action: Swift.String?
        public var installationId: Int64?
        public var repositoryId: Int64?
        public var throttledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Swift.String?

        public init(
            id: Int64,
            guid: Swift.String,
            deliveredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            redelivery: Bool,
            duration: Double,
            status: Swift.String,
            statusCode: Int64,
            event: Swift.String,
            request: GitHub.HookDelivery.Request,
            response: GitHub.HookDelivery.Response,
            action: Swift.String? = nil,
            installationId: Int64? = nil,
            repositoryId: Int64? = nil,
            throttledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Swift.String? = nil
        ) {
            self.id = id
            self.guid = guid
            self.deliveredAt = deliveredAt
            self.redelivery = redelivery
            self.duration = duration
            self.status = status
            self.statusCode = statusCode
            self.event = event
            self.request = request
            self.response = response
            self.action = action
            self.installationId = installationId
            self.repositoryId = repositoryId
            self.throttledAt = throttledAt
            self.url = url
        }
    }
}

extension GitHub.HookDelivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Request: Hashable, Sendable, JSON.Coded {
        public var headers: JSON?
        public var payload: JSON?

        public init(headers: JSON? = nil, payload: JSON? = nil) {
            self.headers = headers
            self.payload = payload
        }
    }
}

extension GitHub.HookDelivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        public var headers: JSON?
        public var payload: Swift.String?

        public init(headers: JSON? = nil, payload: Swift.String? = nil) {
            self.headers = headers
            self.payload = payload
        }
    }
}
