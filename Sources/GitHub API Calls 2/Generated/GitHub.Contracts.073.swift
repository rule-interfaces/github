public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types

extension GitHub.Path.Repos.Item.Actions.Runners {
    public struct GenerateJitconfig: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions.Runners {
    public var generateJitconfig: GitHub.Path.Repos.Item.Actions.Runners.GenerateJitconfig { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Actions.Runners.GenerateJitconfig {
    public func create(
        name: Swift.String,
        runnerGroupId: Int64,
        labels: [Swift.String],
        workFolder: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Actions.Runners.GenerateJitconfig.Reply.Create {
        try await self.contract.repos.actions.runners.generateJitconfig.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Actions.Runners.GenerateJitconfig.Request.Create(name: name, runnerGroupId: runnerGroupId, labels: labels, workFolder: workFolder)
        )
    }
}
