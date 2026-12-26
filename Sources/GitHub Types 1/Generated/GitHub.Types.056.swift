public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiInsightsSummaryStats: Hashable, Sendable, JSON.Coded {
        public var totalRequestCount: Int64?
        public var rateLimitedRequestCount: Int64?

        public init(totalRequestCount: Int64? = nil, rateLimitedRequestCount: Int64? = nil) {
            self.totalRequestCount = totalRequestCount
            self.rateLimitedRequestCount = rateLimitedRequestCount
        }
    }
}
