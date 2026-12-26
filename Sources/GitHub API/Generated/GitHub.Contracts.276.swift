public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Enterprise.CodeSecurity.Configuration {
    public struct Repositories: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
        package let configurationId: Int64
    }
}

extension GitHub.Path.Enterprise.CodeSecurity.Configuration {
    public var repositories: GitHub.Path.Enterprise.CodeSecurity.Configuration.Repositories { .init(contract: contract, enterprise: enterprise, configurationId: configurationId) }
}

extension GitHub.Path.Enterprise.CodeSecurity.Configuration.Repositories {
    public func list(
        perPage: Int64? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        status: Swift.String? = nil
    ) async throws(GitHub.Failure) -> [GitHub.CodeSecurityConfigurationRepositories] {
        try await self.contract.enterprises.codeSecurity.configurations.repositories.list(
            enterprise: self.enterprise,
            configurationId: self.configurationId,
            GitHubContracts9.Enterprises.CodeSecurity.Configurations.Repositories.Request.ListQuery(perPage: perPage, before: before, after: after, status: status)
        )
    }
}
