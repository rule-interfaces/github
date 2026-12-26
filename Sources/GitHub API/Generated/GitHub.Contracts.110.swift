public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path {
    public struct Repositories: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var repositories: GitHub.Path.Repositories { .init(contract: contract) }
}

extension GitHub.Path.Repositories {
    public func list(since: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.MinimalRepository] {
        try await self.contract.repositories.list(GitHubContracts9.Repositories.Request.ListQuery(since: since)).body
    }

    public func listReply(since: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Repositories.Reply.ListHeaders, [GitHub.MinimalRepository]> {
        try await self.contract.repositories.list(GitHubContracts9.Repositories.Request.ListQuery(since: since))
    }
}
