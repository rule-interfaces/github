public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.User {
    public struct Keys: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User {
    public var keys: GitHub.Path.User.Keys { .init(contract: contract) }
}

extension GitHub.Path.User.Keys {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Key] {
        try await self.contract.user.keys.list(GitHubContracts10.User.Keys.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func create(key: Swift.String, title: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.Key {
        try await self.contract.user.keys.create(GitHubContracts10.User.Keys.Request.Create(key: key, title: title))
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Keys.Reply.ListHeaders, [GitHub.Key]> {
        try await self.contract.user.keys.list(GitHubContracts10.User.Keys.Request.ListQuery(perPage: perPage, page: page))
    }
}
