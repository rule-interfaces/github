public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployKey: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var key: Swift.String
        public var url: Swift.String
        public var title: Swift.String
        public var verified: Bool
        public var createdAt: Swift.String
        public var readOnly: Bool
        public var addedBy: Swift.String?
        public var lastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var enabled: Bool?

        public init(
            id: Int64,
            key: Swift.String,
            url: Swift.String,
            title: Swift.String,
            verified: Bool,
            createdAt: Swift.String,
            readOnly: Bool,
            addedBy: Swift.String? = nil,
            lastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enabled: Bool? = nil
        ) {
            self.id = id
            self.key = key
            self.url = url
            self.title = title
            self.verified = verified
            self.createdAt = createdAt
            self.readOnly = readOnly
            self.addedBy = addedBy
            self.lastUsed = lastUsed
            self.enabled = enabled
        }
    }
}
