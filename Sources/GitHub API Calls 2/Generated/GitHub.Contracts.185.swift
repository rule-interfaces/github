public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Copilot.CodeReview {
    public struct Settings: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Copilot.CodeReview {
    public var settings: GitHub.Path.Repos.Item.Copilot.CodeReview.Settings { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Copilot.CodeReview.Settings {
    public func get() async throws(GitHub.Failure) -> GitHub.RepositoryCopilotCodeReviewSettings { try await self.contract.repos.copilot.codeReview.settings.get(owner: self.owner, repo: self.repo) }

    public func update(
        reviewEffort: Swift.String? = nil,
        severityFilter: GitHubContracts5.Repos.Copilot.CodeReview.Settings.Request.Update.SeverityFilter? = nil,
        customInstructionsEnabled: Bool? = nil,
        mcpEnabled: Bool? = nil,
        crossRepoContextEnabled: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHub.RepositoryCopilotCodeReviewSettings {
        try await self.contract.repos.copilot.codeReview.settings.update(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.Copilot.CodeReview.Settings.Request.Update(
                reviewEffort: reviewEffort,
                severityFilter: severityFilter,
                customInstructionsEnabled: customInstructionsEnabled,
                mcpEnabled: mcpEnabled,
                crossRepoContextEnabled: crossRepoContextEnabled
            )
        )
    }
}
