public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types

extension GitHub.Path.Repos.Item.CheckSuites {
    public struct Preferences: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.CheckSuites {
    public var preferences: GitHub.Path.Repos.Item.CheckSuites.Preferences { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.CheckSuites.Preferences {
    public func update(autoTriggerChecks: [GitHubContracts5.Repos.CheckSuites.Preferences.Request.Update.AutoTriggerChecks]? = nil) async throws(GitHub.Failure) -> GitHub.CheckSuitePreference {
        try await self.contract.repos.checkSuites.preferences.update(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.CheckSuites.Preferences.Request.Update(autoTriggerChecks: autoTriggerChecks)
        )
    }
}
