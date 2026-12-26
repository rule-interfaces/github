public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomDeploymentRuleApp: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var slug: Swift.String
        public var integrationUrl: Swift.String
        public var nodeId: Swift.String

        public init(id: Int64, slug: Swift.String, integrationUrl: Swift.String, nodeId: Swift.String) {
            self.id = id
            self.slug = slug
            self.integrationUrl = integrationUrl
            self.nodeId = nodeId
        }
    }
}
