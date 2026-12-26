public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Copilot.CodeReview {
    public struct Runner: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Copilot.CodeReview {
    public var runner: GitHub.Path.Orgs.Item.Copilot.CodeReview.Runner { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Copilot.CodeReview.Runner {
    public func get() async throws(GitHub.Failure) -> GitHub.OrganizationCopilotCodeReviewRunner { try await self.contract.orgs.copilot.codeReview.runner.get(org: self.org) }

    public func replace(
        runnerType: GitHubContracts2.Orgs.Copilot.CodeReview.Runner.Request.Replace.RunnerType,
        runnerLabels: [Swift.String]? = nil,
        runnerGroupName: Swift.String? = nil,
        allowRepositoryCustomization: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHub.OrganizationCopilotCodeReviewRunner {
        try await self.contract.orgs.copilot.codeReview.runner.replace(
            org: self.org,
            GitHubContracts2.Orgs.Copilot.CodeReview.Runner.Request.Replace(
                runnerType: runnerType,
                runnerLabels: runnerLabels,
                runnerGroupName: runnerGroupName,
                allowRepositoryCustomization: allowRepositoryCustomization
            )
        )
    }
}
