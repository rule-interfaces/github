public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.User {
    public struct SshSigningKeys: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User {
    public var sshSigningKeys: GitHub.Path.User.SshSigningKeys { .init(contract: contract) }
}

extension GitHub.Path.User.SshSigningKeys {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.SshSigningKey] {
        try await self.contract.user.sshSigningKeys.list(GitHubContracts10.User.SshSigningKeys.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func create(key: Swift.String, title: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.SshSigningKey {
        try await self.contract.user.sshSigningKeys.create(GitHubContracts10.User.SshSigningKeys.Request.Create(key: key, title: title))
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.SshSigningKeys.Reply.ListHeaders, [GitHub.SshSigningKey]> {
        try await self.contract.user.sshSigningKeys.list(GitHubContracts10.User.SshSigningKeys.Request.ListQuery(perPage: perPage, page: page))
    }
}
