public import GitHub
public import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path {
    public struct Organizations: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var organizations: GitHub.Path.Organizations { .init(contract: contract) }
}

extension GitHub.Path.Organizations {
    public func list(since: Int64? = nil, perPage: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.OrganizationSimple] {
        try await self.contract.organizations.list(GitHubContracts9.Organizations.Request.ListQuery(since: since, perPage: perPage)).body
    }

    public func listReply(
        since: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Organizations.Reply.ListHeaders, [GitHub.OrganizationSimple]> {
        try await self.contract.organizations.list(GitHubContracts9.Organizations.Request.ListQuery(since: since, perPage: perPage))
    }
}
