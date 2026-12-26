public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Dependabot {
    public struct RunnerSettings: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Dependabot {
    public var runnerSettings: GitHub.Path.Repos.Item.Dependabot.RunnerSettings { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Dependabot.RunnerSettings {
    public func get() async throws(GitHub.Failure) -> GitHub.DependabotRunnerSettings { try await self.contract.repos.dependabot.runnerSettings.get(owner: self.owner, repo: self.repo) }

    public func replace(
        runnerType: GitHubContracts5.Repos.Dependabot.RunnerSettings.Request.Replace.RunnerType,
        runnerLabels: [Swift.String]? = nil,
        runnerGroup: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHub.DependabotRunnerSettings {
        try await self.contract.repos.dependabot.runnerSettings.replace(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.Dependabot.RunnerSettings.Request.Replace(runnerType: runnerType, runnerLabels: runnerLabels, runnerGroup: runnerGroup)
        )
    }
}
