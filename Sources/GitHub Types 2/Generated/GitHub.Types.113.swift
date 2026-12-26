public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SshSigningKey: Hashable, Sendable, JSON.Coded {
        public var key: Swift.String
        public var id: Int64
        public var title: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(key: Swift.String, id: Int64, title: Swift.String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.key = key
            self.id = id
            self.title = title
            self.createdAt = createdAt
        }
    }
}
