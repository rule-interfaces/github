public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.User {
    public struct GpgKeys: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User {
    public var gpgKeys: GitHub.Path.User.GpgKeys { .init(contract: contract) }
}

extension GitHub.Path.User.GpgKeys {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.GpgKey] {
        try await self.contract.user.gpgKeys.list(GitHubContracts10.User.GpgKeys.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func create(armoredPublicKey: Swift.String, name: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.GpgKey {
        try await self.contract.user.gpgKeys.create(GitHubContracts10.User.GpgKeys.Request.Create(armoredPublicKey: armoredPublicKey, name: name))
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.GpgKeys.Reply.ListHeaders, [GitHub.GpgKey]> {
        try await self.contract.user.gpgKeys.list(GitHubContracts10.User.GpgKeys.Request.ListQuery(perPage: perPage, page: page))
    }
}
