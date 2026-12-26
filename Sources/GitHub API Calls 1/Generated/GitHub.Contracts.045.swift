public import Coder
public import GitHub
public import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension GitHub.Path {
    public struct Gists: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var gists: GitHub.Path.Gists { .init(contract: contract) }
}

extension GitHub.Path.Gists {
    public func list(since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.BaseGist] {
        try await self.contract.gists.list(GitHubContracts9.Gists.Request.ListQuery(since: since, perPage: perPage, page: page)).body
    }

    public func create(
        files: [Swift.String: GitHubContracts9.Gists.Request.Create.Files],
        description: Swift.String? = nil,
        public: GitHubContracts9.Gists.Request.Create.Public? = nil
    ) async throws(GitHub.Failure) -> GitHub.GistSimple {
        try await self.contract.gists.create(GitHubContracts9.Gists.Request.Create(files: files, description: description, public: `public`)).body
    }

    public func listReply(
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Gists.Reply.ListHeaders, [GitHub.BaseGist]> {
        try await self.contract.gists.list(GitHubContracts9.Gists.Request.ListQuery(since: since, perPage: perPage, page: page))
    }

    public func createReply(
        files: [Swift.String: GitHubContracts9.Gists.Request.Create.Files],
        description: Swift.String? = nil,
        public: GitHubContracts9.Gists.Request.Create.Public? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Gists.Reply.CreateHeaders, GitHub.GistSimple> {
        try await self.contract.gists.create(GitHubContracts9.Gists.Request.Create(files: files, description: description, public: `public`))
    }
}
