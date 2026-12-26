public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Copilot.Policies {
    public struct CodeReview: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Copilot.Policies {
    public var codeReview: GitHub.Path.Orgs.Item.Copilot.Policies.CodeReview { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Copilot.Policies.CodeReview {
    public func get() async throws(GitHub.Failure) -> GitHub.OrganizationCopilotCodeReviewPolicy { try await self.contract.orgs.copilot.policies.codeReview.get(org: self.org) }

    public func replace(state: GitHubContracts2.Orgs.Copilot.Policies.CodeReview.Request.Replace.State) async throws(GitHub.Failure) {
        try await self.contract.orgs.copilot.policies.codeReview.replace(org: self.org, GitHubContracts2.Orgs.Copilot.Policies.CodeReview.Request.Replace(state: state))
    }
}
