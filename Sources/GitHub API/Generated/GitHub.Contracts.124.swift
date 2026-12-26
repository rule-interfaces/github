public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.User.Codespaces {
    public struct Secrets: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User.Codespaces {
    public var secrets: GitHub.Path.User.Codespaces.Secrets { .init(contract: contract) }
}

extension GitHub.Path.User.Codespaces.Secrets {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts10.User.Codespaces.Secrets.Reply.List {
        try await self.contract.user.codespaces.secrets.list(GitHubContracts10.User.Codespaces.Secrets.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Codespaces.Secrets.Reply.ListHeaders, GitHubContracts10.User.Codespaces.Secrets.Reply.List> {
        try await self.contract.user.codespaces.secrets.list(GitHubContracts10.User.Codespaces.Secrets.Request.ListQuery(perPage: perPage, page: page))
    }
}
