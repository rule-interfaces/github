public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Enterprise.CodeSecurity.Configurations {
    public struct Defaults: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise.CodeSecurity.Configurations {
    public var defaults: GitHub.Path.Enterprise.CodeSecurity.Configurations.Defaults { .init(contract: contract, enterprise: enterprise) }
}

extension GitHub.Path.Enterprise.CodeSecurity.Configurations.Defaults {
    public func list() async throws(GitHub.Failure) -> [GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Reply.List] {
        try await self.contract.enterprises.codeSecurity.configurations.defaults.list(enterprise: self.enterprise)
    }
}
