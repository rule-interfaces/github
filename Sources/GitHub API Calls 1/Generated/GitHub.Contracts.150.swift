public import GitHub
import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Actions.Secret {
    public struct Repository: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let secretName: Swift.String
        package let repositoryId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Actions.Secret {
    public func repository(_ repositoryId: Int64) -> GitHub.Path.Orgs.Item.Actions.Secret.Repository { .init(contract: contract, org: org, secretName: secretName, repositoryId: repositoryId) }
}

extension GitHub.Path.Orgs.Item.Actions.Secret.Repository {
    public func replace() async throws(GitHub.Failure) {
        try await self.contract.orgs.actions.secrets.repositories.replace(org: self.org, secretName: self.secretName, repositoryId: self.repositoryId)
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.actions.secrets.repositories.delete(org: self.org, secretName: self.secretName, repositoryId: self.repositoryId) }
}
