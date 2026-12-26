public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Actions {
    public struct Runners: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions {
    public var runners: GitHub.Path.Orgs.Item.Actions.Runners { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.Runners {
    public func list(name: Swift.String? = nil, perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.Runners.Reply.List {
        try await self.contract.orgs.actions.runners.list(org: self.org, GitHubContracts1.Orgs.Actions.Runners.Request.ListQuery(name: name, perPage: perPage, page: page)).body
    }

    public func listReply(
        name: Swift.String? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts1.Orgs.Actions.Runners.Reply.ListHeaders, GitHubContracts1.Orgs.Actions.Runners.Reply.List> {
        try await self.contract.orgs.actions.runners.list(org: self.org, GitHubContracts1.Orgs.Actions.Runners.Request.ListQuery(name: name, perPage: perPage, page: page))
    }
}
