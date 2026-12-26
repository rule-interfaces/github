public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item {
    public struct Members: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var members: GitHub.Path.Orgs.Item.Members { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Members {
    public func list(
        filter: GitHubContracts2.Orgs.Members.Request.ListQuery.Filter? = nil,
        role: GitHubContracts2.Orgs.Members.Request.ListQuery.Role? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.SimpleUser] {
        try await self.contract.orgs.members.list(org: self.org, GitHubContracts2.Orgs.Members.Request.ListQuery(filter: filter, role: role, perPage: perPage, page: page)).body
    }

    public func listReply(
        filter: GitHubContracts2.Orgs.Members.Request.ListQuery.Filter? = nil,
        role: GitHubContracts2.Orgs.Members.Request.ListQuery.Role? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.Members.Reply.ListHeaders, [GitHub.SimpleUser]> {
        try await self.contract.orgs.members.list(org: self.org, GitHubContracts2.Orgs.Members.Request.ListQuery(filter: filter, role: role, perPage: perPage, page: page))
    }
}
