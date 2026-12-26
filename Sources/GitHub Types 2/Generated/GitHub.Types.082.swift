public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentProtectionRule: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var enabled: Bool
        public var app: GitHub.CustomDeploymentRuleApp

        public init(id: Int64, nodeId: Swift.String, enabled: Bool, app: GitHub.CustomDeploymentRuleApp) {
            self.id = id
            self.nodeId = nodeId
            self.enabled = enabled
            self.app = app
        }
    }
}
