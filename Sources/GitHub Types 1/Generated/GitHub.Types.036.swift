public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsArtifactAndLogRetentionResponse: Hashable, Sendable, JSON.Coded {
        public var days: Int64
        public var maximumAllowedDays: Int64

        public init(days: Int64, maximumAllowedDays: Int64) {
            self.days = days
            self.maximumAllowedDays = maximumAllowedDays
        }
    }
}
