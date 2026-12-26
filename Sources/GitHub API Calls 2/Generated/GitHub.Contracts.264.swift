public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Properties {
    public struct Values: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Properties {
    public var values: GitHub.Path.Repos.Item.Properties.Values { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Properties.Values {
    public func list() async throws(GitHub.Failure) -> [GitHub.CustomPropertyValue] { try await self.contract.repos.properties.values.list(owner: self.owner, repo: self.repo) }

    public func update(properties: [GitHub.CustomPropertyValue]) async throws(GitHub.Failure) {
        try await self.contract.repos.properties.values.update(owner: self.owner, repo: self.repo, GitHubContracts7.Repos.Properties.Values.Request.Update(properties: properties))
    }
}
