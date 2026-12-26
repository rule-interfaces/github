public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Actions.Runners {
    public struct RemoveToken: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions.Runners {
    public var removeToken: GitHub.Path.Repos.Item.Actions.Runners.RemoveToken { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Actions.Runners.RemoveToken {
    public func create() async throws(GitHub.Failure) -> GitHub.AuthenticationToken { try await self.contract.repos.actions.runners.removeToken.create(owner: self.owner, repo: self.repo) }
}
