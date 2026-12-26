public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Actions.HostedRunners.Images {
    public struct Partner: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.HostedRunners.Images {
    public var partner: GitHub.Path.Orgs.Item.Actions.HostedRunners.Images.Partner { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.HostedRunners.Images.Partner {
    public func list() async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.HostedRunners.Images.Partner.Reply.List {
        try await self.contract.orgs.actions.hostedRunners.images.partner.list(org: self.org)
    }
}
