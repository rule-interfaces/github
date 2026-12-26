public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.User {
    public struct SocialAccounts: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User {
    public var socialAccounts: GitHub.Path.User.SocialAccounts { .init(contract: contract) }
}

extension GitHub.Path.User.SocialAccounts {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.SocialAccount] {
        try await self.contract.user.socialAccounts.list(GitHubContracts10.User.SocialAccounts.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func create(accountUrls: [Swift.String]) async throws(GitHub.Failure) -> [GitHub.SocialAccount] {
        try await self.contract.user.socialAccounts.create(GitHubContracts10.User.SocialAccounts.Request.Create(accountUrls: accountUrls))
    }

    public func delete(accountUrls: [Swift.String]) async throws(GitHub.Failure) {
        try await self.contract.user.socialAccounts.delete(GitHubContracts10.User.SocialAccounts.Request.Delete(accountUrls: accountUrls))
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.SocialAccounts.Reply.ListHeaders, [GitHub.SocialAccount]> {
        try await self.contract.user.socialAccounts.list(GitHubContracts10.User.SocialAccounts.Request.ListQuery(perPage: perPage, page: page))
    }
}
