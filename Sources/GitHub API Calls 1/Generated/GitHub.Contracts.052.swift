public import GitHub
public import GitHub_API_Contracts_9
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Installation {
    public struct Repositories: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.Installation {
    public var repositories: GitHub.Path.Installation.Repositories { .init(contract: contract) }
}

extension GitHub.Path.Installation.Repositories {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts9.Installation.Repositories.Reply.List {
        try await self.contract.installation.repositories.list(GitHubContracts9.Installation.Repositories.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Installation.Repositories.Reply.ListHeaders, GitHubContracts9.Installation.Repositories.Reply.List> {
        try await self.contract.installation.repositories.list(GitHubContracts9.Installation.Repositories.Request.ListQuery(perPage: perPage, page: page))
    }
}
