public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Dependabot.RepositoryAccess {
    public struct DefaultLevel: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Dependabot.RepositoryAccess {
    public var defaultLevel: GitHub.Path.Orgs.Item.Dependabot.RepositoryAccess.DefaultLevel { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Dependabot.RepositoryAccess.DefaultLevel {
    public func replace(defaultLevel: GitHubContracts2.Orgs.Dependabot.RepositoryAccess.DefaultLevel.Request.Replace.DefaultLevel) async throws(GitHub.Failure) {
        try await self.contract.orgs.dependabot.repositoryAccess.defaultLevel.replace(
            org: self.org,
            GitHubContracts2.Orgs.Dependabot.RepositoryAccess.DefaultLevel.Request.Replace(defaultLevel: defaultLevel)
        )
    }
}
