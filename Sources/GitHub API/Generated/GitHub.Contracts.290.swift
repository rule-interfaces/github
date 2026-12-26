public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Enterprise.Copilot.Policies {
    public struct CodingAgent: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise.Copilot.Policies {
    public var codingAgent: GitHub.Path.Enterprise.Copilot.Policies.CodingAgent { .init(contract: contract, enterprise: enterprise) }
}

extension GitHub.Path.Enterprise.Copilot.Policies.CodingAgent {
    public func replace(policyState: GitHubContracts9.Enterprises.Copilot.Policies.CodingAgent.Request.Replace.PolicyState) async throws(GitHub.Failure) {
        try await self.contract.enterprises.copilot.policies.codingAgent.replace(
            enterprise: self.enterprise,
            GitHubContracts9.Enterprises.Copilot.Policies.CodingAgent.Request.Replace(policyState: policyState)
        )
    }
}
