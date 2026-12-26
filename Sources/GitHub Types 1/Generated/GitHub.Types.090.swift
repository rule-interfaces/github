public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Autolink: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var keyPrefix: Swift.String
        public var urlTemplate: Swift.String
        public var isAlphanumeric: Bool
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(id: Int64, keyPrefix: Swift.String, urlTemplate: Swift.String, isAlphanumeric: Bool, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.id = id
            self.keyPrefix = keyPrefix
            self.urlTemplate = urlTemplate
            self.isAlphanumeric = isAlphanumeric
            self.updatedAt = updatedAt
        }
    }
}
