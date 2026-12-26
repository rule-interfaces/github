public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: Swift.String
        public var id: Int64
        public var url: Swift.String
        public var title: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var verified: Bool
        public var readOnly: Bool
        public var lastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            key: Swift.String,
            id: Int64,
            url: Swift.String,
            title: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            verified: Bool,
            readOnly: Bool,
            lastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.key = key
            self.id = id
            self.url = url
            self.title = title
            self.createdAt = createdAt
            self.verified = verified
            self.readOnly = readOnly
            self.lastUsed = lastUsed
        }
    }
}
