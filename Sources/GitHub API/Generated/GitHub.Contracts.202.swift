public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Users.Item {
    public struct Following: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item {
    public var following: GitHub.Path.Users.Item.Following { .init(contract: contract, username: username) }
}

extension GitHub.Path.Users.Item.Following {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.SimpleUser] {
        try await self.contract.users.following.list(username: self.username, GitHubContracts10.Users.Following.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.Following.Reply.ListHeaders, [GitHub.SimpleUser]> {
        try await self.contract.users.following.list(username: self.username, GitHubContracts10.Users.Following.Request.ListQuery(perPage: perPage, page: page))
    }
}
