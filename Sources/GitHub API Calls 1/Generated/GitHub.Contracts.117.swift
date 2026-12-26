public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item.Actions.Permissions {
    public struct SelfHostedRunners: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.Permissions {
    public var selfHostedRunners: GitHub.Path.Orgs.Item.Actions.Permissions.SelfHostedRunners { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.Permissions.SelfHostedRunners {
    public func get() async throws(GitHub.Failure) -> GitHub.SelfHostedRunnersSettings { try await self.contract.orgs.actions.permissions.selfHostedRunners.get(org: self.org) }

    public func replace(enabledRepositories: GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Request.Replace.EnabledRepositories) async throws(GitHub.Failure) {
        try await self.contract.orgs.actions.permissions.selfHostedRunners.replace(
            org: self.org,
            GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Request.Replace(enabledRepositories: enabledRepositories)
        )
    }
}
