public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Dependabot {
    public struct RepositoryAccess: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Dependabot {
    public var repositoryAccess: GitHub.Path.Orgs.Item.Dependabot.RepositoryAccess { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Dependabot.RepositoryAccess {
    public func get(page: Int64? = nil, perPage: Int64? = nil) async throws(GitHub.Failure) -> GitHub.DependabotRepositoryAccessDetails {
        try await self.contract.orgs.dependabot.repositoryAccess.get(org: self.org, GitHubContracts2.Orgs.Dependabot.RepositoryAccess.Request.GetQuery(page: page, perPage: perPage))
    }

    public func update(repositoryIdsToAdd: [Int64]? = nil, repositoryIdsToRemove: [Int64]? = nil) async throws(GitHub.Failure) {
        try await self.contract.orgs.dependabot.repositoryAccess.update(
            org: self.org,
            GitHubContracts2.Orgs.Dependabot.RepositoryAccess.Request.Update(repositoryIdsToAdd: repositoryIdsToAdd, repositoryIdsToRemove: repositoryIdsToRemove)
        )
    }
}
