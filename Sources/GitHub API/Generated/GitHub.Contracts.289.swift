public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Enterprise.Copilot.Policies {
    public struct CodeReview: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise.Copilot.Policies {
    public var codeReview: GitHub.Path.Enterprise.Copilot.Policies.CodeReview { .init(contract: contract, enterprise: enterprise) }
}

extension GitHub.Path.Enterprise.Copilot.Policies.CodeReview {
    public func get() async throws(GitHub.Failure) -> GitHub.EnterpriseCopilotCodeReviewPolicy { try await self.contract.enterprises.copilot.policies.codeReview.get(enterprise: self.enterprise) }

    public func replace(policyState: GitHubContracts9.Enterprises.Copilot.Policies.CodeReview.Request.Replace.PolicyState) async throws(GitHub.Failure) {
        try await self.contract.enterprises.copilot.policies.codeReview.replace(
            enterprise: self.enterprise,
            GitHubContracts9.Enterprises.Copilot.Policies.CodeReview.Request.Replace(policyState: policyState)
        )
    }
}
