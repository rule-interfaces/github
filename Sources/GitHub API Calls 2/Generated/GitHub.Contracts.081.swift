public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Actions.Variables {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let name: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions.Variables {
    public func callAsFunction(_ name: Swift.String) -> GitHub.Path.Repos.Item.Actions.Variables.Item { .init(contract: contract, owner: owner, repo: repo, name: name) }
}

extension GitHub.Path.Repos.Item.Actions.Variables.Item {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsVariable { try await self.contract.repos.actions.variables.get(owner: self.owner, repo: self.repo, name: self.name) }

    public func update(name: Swift.String? = nil, value: Swift.String? = nil) async throws(GitHub.Failure) {
        try await self.contract.repos.actions.variables.update(owner: self.owner, repo: self.repo, name: self.name, GitHubContracts4.Repos.Actions.Variables.Request.Update(name: name, value: value))
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.actions.variables.delete(owner: self.owner, repo: self.repo, name: self.name) }
}
