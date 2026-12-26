public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Users.Item {
    public struct Orgs: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item {
    public var orgs: GitHub.Path.Users.Item.Orgs { .init(contract: contract, username: username) }
}

extension GitHub.Path.Users.Item.Orgs {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.OrganizationSimple] {
        try await self.contract.users.orgs.list(username: self.username, GitHubContracts10.Users.Orgs.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.Orgs.Reply.ListHeaders, [GitHub.OrganizationSimple]> {
        try await self.contract.users.orgs.list(username: self.username, GitHubContracts10.Users.Orgs.Request.ListQuery(perPage: perPage, page: page))
    }
}
