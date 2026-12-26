public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Dependabot {
    public struct Secrets: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Dependabot {
    public var secrets: GitHub.Path.Orgs.Item.Dependabot.Secrets { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Dependabot.Secrets {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.Dependabot.Secrets.Reply.List {
        try await self.contract.orgs.dependabot.secrets.list(org: self.org, GitHubContracts2.Orgs.Dependabot.Secrets.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.Dependabot.Secrets.Reply.ListHeaders, GitHubContracts2.Orgs.Dependabot.Secrets.Reply.List> {
        try await self.contract.orgs.dependabot.secrets.list(org: self.org, GitHubContracts2.Orgs.Dependabot.Secrets.Request.ListQuery(perPage: perPage, page: page))
    }
}
