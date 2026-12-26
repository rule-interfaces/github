public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentBranchPolicySettings: Hashable, Sendable, JSON.Coded {
        public var protectedBranches: Bool
        public var customBranchPolicies: Bool

        public init(protectedBranches: Bool, customBranchPolicies: Bool) {
            self.protectedBranches = protectedBranches
            self.customBranchPolicies = customBranchPolicies
        }
    }
}
