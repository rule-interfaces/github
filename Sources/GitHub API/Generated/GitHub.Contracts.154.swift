public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.User {
    public struct RepositoryInvitations: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User {
    public var repositoryInvitations: GitHub.Path.User.RepositoryInvitations { .init(contract: contract) }
}

extension GitHub.Path.User.RepositoryInvitations {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.RepositoryInvitation] {
        try await self.contract.user.repositoryInvitations.list(GitHubContracts10.User.RepositoryInvitations.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.RepositoryInvitations.Reply.ListHeaders, [GitHub.RepositoryInvitation]> {
        try await self.contract.user.repositoryInvitations.list(GitHubContracts10.User.RepositoryInvitations.Request.ListQuery(perPage: perPage, page: page))
    }
}
