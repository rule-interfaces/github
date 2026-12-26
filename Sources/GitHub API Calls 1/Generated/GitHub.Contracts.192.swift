public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.CodeSecurity.Configuration {
    public struct Repositories: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let configurationId: Int64
    }
}

extension GitHub.Path.Orgs.Item.CodeSecurity.Configuration {
    public var repositories: GitHub.Path.Orgs.Item.CodeSecurity.Configuration.Repositories { .init(contract: contract, org: org, configurationId: configurationId) }
}

extension GitHub.Path.Orgs.Item.CodeSecurity.Configuration.Repositories {
    public func list(
        perPage: Int64? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        status: Swift.String? = nil
    ) async throws(GitHub.Failure) -> [GitHub.CodeSecurityConfigurationRepositories] {
        try await self.contract.orgs.codeSecurity.configurations.repositories.list(
            org: self.org,
            configurationId: self.configurationId,
            GitHubContracts2.Orgs.CodeSecurity.Configurations.Repositories.Request.ListQuery(perPage: perPage, before: before, after: after, status: status)
        )
    }
}
