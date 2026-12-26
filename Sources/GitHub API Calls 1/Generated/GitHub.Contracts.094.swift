public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Actions.Cache {
    public struct UsageByRepository: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.Cache {
    public var usageByRepository: GitHub.Path.Orgs.Item.Actions.Cache.UsageByRepository { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.Cache.UsageByRepository {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.Cache.UsageByRepository.Reply.List {
        try await self.contract.orgs.actions.cache.usageByRepository.list(org: self.org, GitHubContracts1.Orgs.Actions.Cache.UsageByRepository.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts1.Orgs.Actions.Cache.UsageByRepository.Reply.ListHeaders, GitHubContracts1.Orgs.Actions.Cache.UsageByRepository.Reply.List> {
        try await self.contract.orgs.actions.cache.usageByRepository.list(org: self.org, GitHubContracts1.Orgs.Actions.Cache.UsageByRepository.Request.ListQuery(perPage: perPage, page: page))
    }
}
