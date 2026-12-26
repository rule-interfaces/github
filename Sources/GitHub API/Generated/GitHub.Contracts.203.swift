public import Coder
public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension GitHub.Path.Users.Item {
    public struct Gists: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item {
    public var gists: GitHub.Path.Users.Item.Gists { .init(contract: contract, username: username) }
}

extension GitHub.Path.Users.Item.Gists {
    public func list(since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.BaseGist] {
        try await self.contract.users.gists.list(username: self.username, GitHubContracts10.Users.Gists.Request.ListQuery(since: since, perPage: perPage, page: page)).body
    }

    public func listReply(
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.Gists.Reply.ListHeaders, [GitHub.BaseGist]> {
        try await self.contract.users.gists.list(username: self.username, GitHubContracts10.Users.Gists.Request.ListQuery(since: since, perPage: perPage, page: page))
    }
}
