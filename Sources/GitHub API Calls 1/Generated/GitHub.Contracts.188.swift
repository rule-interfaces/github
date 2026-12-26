public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.CodeSecurity.Configurations {
    public struct Defaults: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.CodeSecurity.Configurations {
    public var defaults: GitHub.Path.Orgs.Item.CodeSecurity.Configurations.Defaults { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.CodeSecurity.Configurations.Defaults {
    public func list() async throws(GitHub.Failure) -> [GitHubContracts2.Orgs.CodeSecurity.Configurations.Defaults.Reply.List] {
        try await self.contract.orgs.codeSecurity.configurations.defaults.list(org: self.org)
    }
}
