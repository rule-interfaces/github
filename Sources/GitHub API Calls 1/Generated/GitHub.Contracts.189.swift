public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.CodeSecurity.Configurations {
    public struct Detach: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.CodeSecurity.Configurations {
    public var detach: GitHub.Path.Orgs.Item.CodeSecurity.Configurations.Detach { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.CodeSecurity.Configurations.Detach {
    public func delete(selectedRepositoryIds: [Int64]) async throws(GitHub.Failure) {
        try await self.contract.orgs.codeSecurity.configurations.detach.delete(
            org: self.org,
            GitHubContracts2.Orgs.CodeSecurity.Configurations.Detach.Request.Delete(selectedRepositoryIds: selectedRepositoryIds)
        )
    }
}
