public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Actions.Cache {
    public struct Usage: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.Cache {
    public var usage: GitHub.Path.Orgs.Item.Actions.Cache.Usage { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.Cache.Usage {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsCacheUsageOrgEnterprise { try await self.contract.orgs.actions.cache.usage.get(org: self.org).body }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts1.Orgs.Actions.Cache.Usage.Reply.GetHeaders, GitHub.ActionsCacheUsageOrgEnterprise> {
        try await self.contract.orgs.actions.cache.usage.get(org: self.org)
    }
}
