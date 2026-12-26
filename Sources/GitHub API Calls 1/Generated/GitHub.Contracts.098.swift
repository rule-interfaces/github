public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Actions.HostedRunners.Images {
    public struct GithubOwned: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.HostedRunners.Images {
    public var githubOwned: GitHub.Path.Orgs.Item.Actions.HostedRunners.Images.GithubOwned { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.HostedRunners.Images.GithubOwned {
    public func list() async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.HostedRunners.Images.GithubOwned.Reply.List {
        try await self.contract.orgs.actions.hostedRunners.images.githubOwned.list(org: self.org)
    }
}
