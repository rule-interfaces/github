public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Labels {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let name: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Labels {
    public func callAsFunction(_ name: Swift.String) -> GitHub.Path.Repos.Item.Labels.Item { .init(contract: contract, owner: owner, repo: repo, name: name) }
}

extension GitHub.Path.Repos.Item.Labels.Item {
    public func get() async throws(GitHub.Failure) -> GitHub.Label { try await self.contract.repos.labels.get(owner: self.owner, repo: self.repo, name: self.name) }

    public func update(newName: Swift.String? = nil, color: Swift.String? = nil, description: Swift.String? = nil, archived: Bool? = nil) async throws(GitHub.Failure) -> GitHub.Label {
        try await self.contract.repos.labels.update(
            owner: self.owner,
            repo: self.repo,
            name: self.name,
            GitHubContracts6.Repos.Labels.Request.Update(newName: newName, color: color, description: description, archived: archived)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.labels.delete(owner: self.owner, repo: self.repo, name: self.name) }
}
