public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Gist {
    public struct Comments: Sendable {
        package let contract: GitHubContracts.API
        package let gistId: Swift.String
    }
}

extension GitHub.Path.Gist {
    public var comments: GitHub.Path.Gist.Comments { .init(contract: contract, gistId: gistId) }
}

extension GitHub.Path.Gist.Comments {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.GistComment] {
        try await self.contract.gists.comments.list(gistId: self.gistId, GitHubContracts9.Gists.Comments.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func create(body: Swift.String) async throws(GitHub.Failure) -> GitHub.GistComment {
        try await self.contract.gists.comments.create(gistId: self.gistId, GitHubContracts9.Gists.Comments.Request.Create(body: body)).body
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Gists.Comments.Reply.ListHeaders, [GitHub.GistComment]> {
        try await self.contract.gists.comments.list(gistId: self.gistId, GitHubContracts9.Gists.Comments.Request.ListQuery(perPage: perPage, page: page))
    }

    public func createReply(body: Swift.String) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Gists.Comments.Reply.CreateHeaders, GitHub.GistComment> {
        try await self.contract.gists.comments.create(gistId: self.gistId, GitHubContracts9.Gists.Comments.Request.Create(body: body))
    }
}
