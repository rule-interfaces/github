public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Actions.HostedRunners {
    public struct MachineSizes: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.HostedRunners {
    public var machineSizes: GitHub.Path.Orgs.Item.Actions.HostedRunners.MachineSizes { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.HostedRunners.MachineSizes {
    public func list() async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.HostedRunners.MachineSizes.Reply.List {
        try await self.contract.orgs.actions.hostedRunners.machineSizes.list(org: self.org)
    }
}
