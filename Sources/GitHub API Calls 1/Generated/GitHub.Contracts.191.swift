public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.CodeSecurity.Configuration {
    public struct Defaults: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let configurationId: Int64
    }
}

extension GitHub.Path.Orgs.Item.CodeSecurity.Configuration {
    public var defaults: GitHub.Path.Orgs.Item.CodeSecurity.Configuration.Defaults { .init(contract: contract, org: org, configurationId: configurationId) }
}

extension GitHub.Path.Orgs.Item.CodeSecurity.Configuration.Defaults {
    public func replace(
        defaultForNewRepos: GitHubContracts2.Orgs.CodeSecurity.Configurations.Defaults.Request.Replace.DefaultForNewRepos? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.CodeSecurity.Configurations.Defaults.Reply.Replace {
        try await self.contract.orgs.codeSecurity.configurations.defaults.replace(
            org: self.org,
            configurationId: self.configurationId,
            GitHubContracts2.Orgs.CodeSecurity.Configurations.Defaults.Request.Replace(defaultForNewRepos: defaultForNewRepos)
        )
    }
}
