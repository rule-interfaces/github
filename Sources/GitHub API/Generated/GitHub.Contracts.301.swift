public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Gist {
    public struct Forks: Sendable {
        package let contract: GitHubContracts.API
        package let gistId: Swift.String
    }
}

extension GitHub.Path.Gist {
    public var forks: GitHub.Path.Gist.Forks { .init(contract: contract, gistId: gistId) }
}

extension GitHub.Path.Gist.Forks {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.GistSimple] {
        try await self.contract.gists.forks.list(gistId: self.gistId, GitHubContracts9.Gists.Forks.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func create() async throws(GitHub.Failure) -> GitHub.BaseGist { try await self.contract.gists.forks.create(gistId: self.gistId).body }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Gists.Forks.Reply.ListHeaders, [GitHub.GistSimple]> {
        try await self.contract.gists.forks.list(gistId: self.gistId, GitHubContracts9.Gists.Forks.Request.ListQuery(perPage: perPage, page: page))
    }

    public func createReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Gists.Forks.Reply.CreateHeaders, GitHub.BaseGist> {
        try await self.contract.gists.forks.create(gistId: self.gistId)
    }
}
