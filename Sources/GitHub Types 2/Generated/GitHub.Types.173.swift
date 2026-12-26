public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningScan: Hashable, Sendable, JSON.Coded {
        public var type: Swift.String?
        public var status: Swift.String?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            type: Swift.String? = nil,
            status: Swift.String? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.type = type
            self.status = status
            self.completedAt = completedAt
            self.startedAt = startedAt
        }
    }
}
