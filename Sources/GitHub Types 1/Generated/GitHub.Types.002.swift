public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HookDeliveryItem: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var guid: Swift.String
        public var deliveredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var redelivery: Bool
        public var duration: Double
        public var status: Swift.String
        public var statusCode: Int64
        public var event: Swift.String
        public var action: Swift.String?
        public var installationId: Int64?
        public var repositoryId: Int64?
        public var throttledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Int64,
            guid: Swift.String,
            deliveredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            redelivery: Bool,
            duration: Double,
            status: Swift.String,
            statusCode: Int64,
            event: Swift.String,
            action: Swift.String? = nil,
            installationId: Int64? = nil,
            repositoryId: Int64? = nil,
            throttledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.guid = guid
            self.deliveredAt = deliveredAt
            self.redelivery = redelivery
            self.duration = duration
            self.status = status
            self.statusCode = statusCode
            self.event = event
            self.action = action
            self.installationId = installationId
            self.repositoryId = repositoryId
            self.throttledAt = throttledAt
        }
    }
}
