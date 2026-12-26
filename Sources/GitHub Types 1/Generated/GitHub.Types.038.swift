public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsForkPrWorkflowsPrivateRepos: Hashable, Sendable, JSON.Coded {
        public var runWorkflowsFromForkPullRequests: Bool
        public var sendWriteTokensToWorkflows: Bool
        public var sendSecretsAndVariables: Bool
        public var requireApprovalForForkPrWorkflows: Bool

        public init(runWorkflowsFromForkPullRequests: Bool, sendWriteTokensToWorkflows: Bool, sendSecretsAndVariables: Bool, requireApprovalForForkPrWorkflows: Bool) {
            self.runWorkflowsFromForkPullRequests = runWorkflowsFromForkPullRequests
            self.sendWriteTokensToWorkflows = sendWriteTokensToWorkflows
            self.sendSecretsAndVariables = sendSecretsAndVariables
            self.requireApprovalForForkPrWorkflows = requireApprovalForForkPrWorkflows
        }
    }
}
