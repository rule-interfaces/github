public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.User {
    public struct Installations: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User {
    public var installations: GitHub.Path.User.Installations { .init(contract: contract) }
}

extension GitHub.Path.User.Installations {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts10.User.Installations.Reply.List {
        try await self.contract.user.installations.list(GitHubContracts10.User.Installations.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Installations.Reply.ListHeaders, GitHubContracts10.User.Installations.Reply.List> {
        try await self.contract.user.installations.list(GitHubContracts10.User.Installations.Request.ListQuery(perPage: perPage, page: page))
    }
}
