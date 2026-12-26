public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleParamsStatusCheckConfiguration: Hashable, Sendable, JSON.Coded {
        public var context: Swift.String
        public var integrationId: Int64?

        public init(context: Swift.String, integrationId: Int64? = nil) {
            self.context = context
            self.integrationId = integrationId
        }
    }
}
