public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item {
    public struct Hooks: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var hooks: GitHub.Path.Orgs.Item.Hooks { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Hooks {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.OrgHook] {
        try await self.contract.orgs.hooks.list(org: self.org, GitHubContracts2.Orgs.Hooks.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func create(
        name: Swift.String,
        config: GitHubContracts2.Orgs.Hooks.Request.Create.Config,
        events: [Swift.String]? = nil,
        active: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHub.OrgHook {
        try await self.contract.orgs.hooks.create(org: self.org, GitHubContracts2.Orgs.Hooks.Request.Create(name: name, config: config, events: events, active: active)).body
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.Hooks.Reply.ListHeaders, [GitHub.OrgHook]> {
        try await self.contract.orgs.hooks.list(org: self.org, GitHubContracts2.Orgs.Hooks.Request.ListQuery(perPage: perPage, page: page))
    }

    public func createReply(
        name: Swift.String,
        config: GitHubContracts2.Orgs.Hooks.Request.Create.Config,
        events: [Swift.String]? = nil,
        active: Bool? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.Hooks.Reply.CreateHeaders, GitHub.OrgHook> {
        try await self.contract.orgs.hooks.create(org: self.org, GitHubContracts2.Orgs.Hooks.Request.Create(name: name, config: config, events: events, active: active))
    }
}
