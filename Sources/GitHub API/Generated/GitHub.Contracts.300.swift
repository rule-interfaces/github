public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Gist {
    public struct Commits: Sendable {
        package let contract: GitHubContracts.API
        package let gistId: Swift.String
    }
}

extension GitHub.Path.Gist {
    public var commits: GitHub.Path.Gist.Commits { .init(contract: contract, gistId: gistId) }
}

extension GitHub.Path.Gist.Commits {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.GistCommit] {
        try await self.contract.gists.commits.list(gistId: self.gistId, GitHubContracts9.Gists.Commits.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Gists.Commits.Reply.ListHeaders, [GitHub.GistCommit]> {
        try await self.contract.gists.commits.list(gistId: self.gistId, GitHubContracts9.Gists.Commits.Request.ListQuery(perPage: perPage, page: page))
    }
}
