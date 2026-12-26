public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAdvisoryEpss: Hashable, Sendable, JSON.Coded {
        public var percentage: Double?
        public var percentile: Double?

        public init(percentage: Double? = nil, percentile: Double? = nil) {
            self.percentage = percentage
            self.percentile = percentile
        }
    }
}
