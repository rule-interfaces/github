public import GitHub
import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item.Actions.Runners {
    public struct Downloads: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.Runners {
    public var downloads: GitHub.Path.Orgs.Item.Actions.Runners.Downloads { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.Runners.Downloads {
    public func list() async throws(GitHub.Failure) -> [GitHub.RunnerApplication] { try await self.contract.orgs.actions.runners.downloads.list(org: self.org) }
}
