public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Actions.Runners {
    public struct Version: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let version: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.Runners {
    public func version(_ version: Swift.String) -> GitHub.Path.Orgs.Item.Actions.Runners.Version { .init(contract: contract, org: org, version: version) }
}

extension GitHub.Path.Orgs.Item.Actions.Runners.Version {
    public func get() async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.Runners.Deprecations.Reply.Get {
        try await self.contract.orgs.actions.runners.deprecations.get(org: self.org, version: self.version)
    }
}
