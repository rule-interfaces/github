public import Coder
public import GitHub
public import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension GitHub.Path.Gists {
    public struct Starred: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.Gists {
    public var starred: GitHub.Path.Gists.Starred { .init(contract: contract) }
}

extension GitHub.Path.Gists.Starred {
    public func list(since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.BaseGist] {
        try await self.contract.gists.starred.list(GitHubContracts9.Gists.Starred.Request.ListQuery(since: since, perPage: perPage, page: page)).body
    }

    public func listReply(
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Gists.Starred.Reply.ListHeaders, [GitHub.BaseGist]> {
        try await self.contract.gists.starred.list(GitHubContracts9.Gists.Starred.Request.ListQuery(since: since, perPage: perPage, page: page))
    }
}
