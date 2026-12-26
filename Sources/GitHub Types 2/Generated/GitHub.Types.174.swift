public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Traffic: Hashable, Sendable, JSON.Coded {
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var uniques: Int64
        public var count: Int64

        public init(timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, uniques: Int64, count: Int64) {
            self.timestamp = timestamp
            self.uniques = uniques
            self.count = count
        }
    }
}
