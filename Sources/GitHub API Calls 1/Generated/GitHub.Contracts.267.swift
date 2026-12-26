public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Members.Item {
    public struct Codespaces: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let username: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Members.Item {
    public var codespaces: GitHub.Path.Orgs.Item.Members.Item.Codespaces { .init(contract: contract, org: org, username: username) }
}

extension GitHub.Path.Orgs.Item.Members.Item.Codespaces {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.Members.Codespaces.Reply.List {
        try await self.contract.orgs.members.codespaces.list(org: self.org, username: self.username, GitHubContracts2.Orgs.Members.Codespaces.Request.ListQuery(perPage: perPage, page: page))
    }
}
