public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Enterprise.CodeSecurity.Configuration {
    public struct Defaults: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
        package let configurationId: Int64
    }
}

extension GitHub.Path.Enterprise.CodeSecurity.Configuration {
    public var defaults: GitHub.Path.Enterprise.CodeSecurity.Configuration.Defaults { .init(contract: contract, enterprise: enterprise, configurationId: configurationId) }
}

extension GitHub.Path.Enterprise.CodeSecurity.Configuration.Defaults {
    public func replace(
        defaultForNewRepos: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Request.Replace.DefaultForNewRepos? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Reply.Replace {
        try await self.contract.enterprises.codeSecurity.configurations.defaults.replace(
            enterprise: self.enterprise,
            configurationId: self.configurationId,
            GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Request.Replace(defaultForNewRepos: defaultForNewRepos)
        )
    }
}
