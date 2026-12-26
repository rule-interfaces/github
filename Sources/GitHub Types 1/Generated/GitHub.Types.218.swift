public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var limit: Int64
        public var remaining: Int64
        public var reset: Int64
        public var used: Int64

        public init(limit: Int64, remaining: Int64, reset: Int64, used: Int64) {
            self.limit = limit
            self.remaining = remaining
            self.reset = reset
            self.used = used
        }
    }
}
