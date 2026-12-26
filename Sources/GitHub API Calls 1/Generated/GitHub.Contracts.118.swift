public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Actions.Permissions.SelfHostedRunners {
    public struct Repositories: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.Permissions.SelfHostedRunners {
    public var repositories: GitHub.Path.Orgs.Item.Actions.Permissions.SelfHostedRunners.Repositories { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.Permissions.SelfHostedRunners.Repositories {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories.Reply.List {
        try await self.contract.orgs.actions.permissions.selfHostedRunners.repositories.list(
            org: self.org,
            GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories.Request.ListQuery(perPage: perPage, page: page)
        )
    }

    public func replace(selectedRepositoryIds: [Int64]) async throws(GitHub.Failure) {
        try await self.contract.orgs.actions.permissions.selfHostedRunners.repositories.replace(
            org: self.org,
            GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories.Request.ReplaceOrgRequest(selectedRepositoryIds: selectedRepositoryIds)
        )
    }
}
