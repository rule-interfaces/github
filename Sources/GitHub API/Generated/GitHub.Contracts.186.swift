public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path {
    public struct Users: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var users: GitHub.Path.Users { .init(contract: contract) }
}

extension GitHub.Path.Users {
    public func list(since: Int64? = nil, perPage: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.SimpleUser] {
        try await self.contract.users.list(GitHubContracts10.Users.Request.ListQuery(since: since, perPage: perPage)).body
    }

    public func listReply(since: Int64? = nil, perPage: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.Reply.ListHeaders, [GitHub.SimpleUser]> {
        try await self.contract.users.list(GitHubContracts10.Users.Request.ListQuery(since: since, perPage: perPage))
    }
}
