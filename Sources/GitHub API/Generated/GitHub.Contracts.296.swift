public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Enterprise.Dependabot {
    public struct RepositoryAccess: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise.Dependabot {
    public var repositoryAccess: GitHub.Path.Enterprise.Dependabot.RepositoryAccess { .init(contract: contract, enterprise: enterprise) }
}

extension GitHub.Path.Enterprise.Dependabot.RepositoryAccess {
    public func get(page: Int64? = nil, perPage: Int64? = nil) async throws(GitHub.Failure) -> GitHub.DependabotRepositoryAccessDetails {
        try await self.contract.enterprises.dependabot.repositoryAccess.get(
            enterprise: self.enterprise,
            GitHubContracts9.Enterprises.Dependabot.RepositoryAccess.Request.GetQuery(page: page, perPage: perPage)
        )
    }

    public func update(repositoryIdsToAdd: [Int64]? = nil, repositoryIdsToRemove: [Int64]? = nil) async throws(GitHub.Failure) {
        try await self.contract.enterprises.dependabot.repositoryAccess.update(
            enterprise: self.enterprise,
            GitHubContracts9.Enterprises.Dependabot.RepositoryAccess.Request.Update(repositoryIdsToAdd: repositoryIdsToAdd, repositoryIdsToRemove: repositoryIdsToRemove)
        )
    }
}
