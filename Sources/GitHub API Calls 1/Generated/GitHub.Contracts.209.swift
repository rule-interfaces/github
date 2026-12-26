public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Copilot.CodeReview {
    public struct Settings: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Copilot.CodeReview {
    public var settings: GitHub.Path.Orgs.Item.Copilot.CodeReview.Settings { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Copilot.CodeReview.Settings {
    public func get() async throws(GitHub.Failure) -> GitHub.OrganizationCopilotCodeReviewSettings { try await self.contract.orgs.copilot.codeReview.settings.get(org: self.org) }

    public func update(defaultReviewEffort: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.OrganizationCopilotCodeReviewSettings {
        try await self.contract.orgs.copilot.codeReview.settings.update(org: self.org, GitHubContracts2.Orgs.Copilot.CodeReview.Settings.Request.Update(defaultReviewEffort: defaultReviewEffort))
    }
}
