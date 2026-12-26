public import GitHub
import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Actions.Variables.Item {
    public struct Repository: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let name: Swift.String
        package let repositoryId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Actions.Variables.Item {
    public func repository(_ repositoryId: Int64) -> GitHub.Path.Orgs.Item.Actions.Variables.Item.Repository { .init(contract: contract, org: org, name: name, repositoryId: repositoryId) }
}

extension GitHub.Path.Orgs.Item.Actions.Variables.Item.Repository {
    public func replace() async throws(GitHub.Failure) { try await self.contract.orgs.actions.variables.repositories.replace(org: self.org, name: self.name, repositoryId: self.repositoryId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.actions.variables.repositories.delete(org: self.org, name: self.name, repositoryId: self.repositoryId) }
}
