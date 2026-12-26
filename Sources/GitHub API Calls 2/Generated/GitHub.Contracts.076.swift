public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types

extension GitHub.Path.Repos.Item.Actions.Runners {
    public struct Version: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let version: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions.Runners {
    public func version(_ version: Swift.String) -> GitHub.Path.Repos.Item.Actions.Runners.Version { .init(contract: contract, owner: owner, repo: repo, version: version) }
}

extension GitHub.Path.Repos.Item.Actions.Runners.Version {
    public func get() async throws(GitHub.Failure) -> GitHubContracts4.Repos.Actions.Runners.Deprecations.Reply.Get {
        try await self.contract.repos.actions.runners.deprecations.get(owner: self.owner, repo: self.repo, version: self.version)
    }
}
