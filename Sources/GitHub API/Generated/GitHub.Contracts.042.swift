public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Environment.Variables {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let environmentName: Swift.String
        package let name: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Environment.Variables {
    public func callAsFunction(_ name: Swift.String) -> GitHub.Path.Repos.Item.Environment.Variables.Item {
        .init(contract: contract, owner: owner, repo: repo, environmentName: environmentName, name: name)
    }
}

extension GitHub.Path.Repos.Item.Environment.Variables.Item {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsVariable {
        try await self.contract.repos.environments.variables.get(owner: self.owner, repo: self.repo, environmentName: self.environmentName, name: self.name)
    }

    public func update(name: Swift.String? = nil, value: Swift.String? = nil) async throws(GitHub.Failure) {
        try await self.contract.repos.environments.variables.update(
            owner: self.owner,
            repo: self.repo,
            environmentName: self.environmentName,
            name: self.name,
            GitHubContracts5.Repos.Environments.Variables.Request.Update(name: name, value: value)
        )
    }

    public func delete() async throws(GitHub.Failure) {
        try await self.contract.repos.environments.variables.delete(owner: self.owner, repo: self.repo, environmentName: self.environmentName, name: self.name)
    }
}
