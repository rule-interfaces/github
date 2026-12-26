public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Actions.Variables.Item {
    public struct Repositories: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let name: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.Variables.Item {
    public var repositories: GitHub.Path.Orgs.Item.Actions.Variables.Item.Repositories { .init(contract: contract, org: org, name: name) }
}

extension GitHub.Path.Orgs.Item.Actions.Variables.Item.Repositories {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.Variables.Repositories.Reply.List {
        try await self.contract.orgs.actions.variables.repositories.list(
            org: self.org,
            name: self.name,
            GitHubContracts1.Orgs.Actions.Variables.Repositories.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func replace(selectedRepositoryIds: [Int64]) async throws(GitHub.Failure) {
        try await self.contract.orgs.actions.variables.repositories.replace(
            org: self.org,
            name: self.name,
            GitHubContracts1.Orgs.Actions.Variables.Repositories.Request.ReplaceOrgNameRequest(selectedRepositoryIds: selectedRepositoryIds)
        )
    }
}
