public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Copilot.CodingAgent.Permissions {
    public struct Repositories: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Copilot.CodingAgent.Permissions {
    public var repositories: GitHub.Path.Orgs.Item.Copilot.CodingAgent.Permissions.Repositories { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Copilot.CodingAgent.Permissions.Repositories {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories.Reply.List {
        try await self.contract.orgs.copilot.codingAgent.permissions.repositories.list(
            org: self.org,
            GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories.Request.ListQuery(perPage: perPage, page: page)
        )
    }

    public func replace(selectedRepositoryIds: [Int64]) async throws(GitHub.Failure) {
        try await self.contract.orgs.copilot.codingAgent.permissions.repositories.replace(
            org: self.org,
            GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories.Request.ReplaceOrgRequest(selectedRepositoryIds: selectedRepositoryIds)
        )
    }
}
