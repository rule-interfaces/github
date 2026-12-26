public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Enterprise.Copilot.Policies {
    public struct CopilotInTheCloud: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise.Copilot.Policies {
    public var copilotInTheCloud: GitHub.Path.Enterprise.Copilot.Policies.CopilotInTheCloud { .init(contract: contract, enterprise: enterprise) }
}

extension GitHub.Path.Enterprise.Copilot.Policies.CopilotInTheCloud {
    public func replace(policyState: GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Request.Replace.PolicyState) async throws(GitHub.Failure) {
        try await self.contract.enterprises.copilot.policies.copilotInTheCloud.replace(
            enterprise: self.enterprise,
            GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Request.Replace(policyState: policyState)
        )
    }
}
