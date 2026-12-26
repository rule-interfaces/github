public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Enterprise.Dependabot.RepositoryAccess {
    public struct DefaultLevel: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise.Dependabot.RepositoryAccess {
    public var defaultLevel: GitHub.Path.Enterprise.Dependabot.RepositoryAccess.DefaultLevel { .init(contract: contract, enterprise: enterprise) }
}

extension GitHub.Path.Enterprise.Dependabot.RepositoryAccess.DefaultLevel {
    public func replace(defaultLevel: GitHubContracts9.Enterprises.Dependabot.RepositoryAccess.DefaultLevel.Request.Replace.DefaultLevel) async throws(GitHub.Failure) {
        try await self.contract.enterprises.dependabot.repositoryAccess.defaultLevel.replace(
            enterprise: self.enterprise,
            GitHubContracts9.Enterprises.Dependabot.RepositoryAccess.DefaultLevel.Request.Replace(defaultLevel: defaultLevel)
        )
    }
}
