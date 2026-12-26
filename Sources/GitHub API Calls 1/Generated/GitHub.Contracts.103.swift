public import GitHub
import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Actions.HostedRunners {
    public struct Limits: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.HostedRunners {
    public var limits: GitHub.Path.Orgs.Item.Actions.HostedRunners.Limits { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.HostedRunners.Limits {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsHostedRunnerLimits { try await self.contract.orgs.actions.hostedRunners.limits.get(org: self.org) }
}
