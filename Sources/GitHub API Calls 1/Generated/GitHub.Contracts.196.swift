public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Codespaces {
    public struct Secrets: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Codespaces {
    public var secrets: GitHub.Path.Orgs.Item.Codespaces.Secrets { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Codespaces.Secrets {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.Codespaces.Secrets.Reply.List {
        try await self.contract.orgs.codespaces.secrets.list(org: self.org, GitHubContracts2.Orgs.Codespaces.Secrets.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.Codespaces.Secrets.Reply.ListHeaders, GitHubContracts2.Orgs.Codespaces.Secrets.Reply.List> {
        try await self.contract.orgs.codespaces.secrets.list(org: self.org, GitHubContracts2.Orgs.Codespaces.Secrets.Request.ListQuery(perPage: perPage, page: page))
    }
}
