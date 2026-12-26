public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Actions {
    public struct Secrets: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions {
    public var secrets: GitHub.Path.Orgs.Item.Actions.Secrets { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.Secrets {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.Secrets.Reply.List {
        try await self.contract.orgs.actions.secrets.list(org: self.org, GitHubContracts1.Orgs.Actions.Secrets.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts1.Orgs.Actions.Secrets.Reply.ListHeaders, GitHubContracts1.Orgs.Actions.Secrets.Reply.List> {
        try await self.contract.orgs.actions.secrets.list(org: self.org, GitHubContracts1.Orgs.Actions.Secrets.Request.ListQuery(perPage: perPage, page: page))
    }
}
