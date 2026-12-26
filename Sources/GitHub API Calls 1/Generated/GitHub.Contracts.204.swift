public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Copilot.Billing {
    public struct Seats: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Copilot.Billing {
    public var seats: GitHub.Path.Orgs.Item.Copilot.Billing.Seats { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Copilot.Billing.Seats {
    public func get(page: Int64? = nil, perPage: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.Copilot.Billing.Seats.Reply.Get {
        try await self.contract.orgs.copilot.billing.seats.get(org: self.org, GitHubContracts2.Orgs.Copilot.Billing.Seats.Request.GetQuery(page: page, perPage: perPage)).body
    }

    public func getReply(
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.Copilot.Billing.Seats.Reply.GetHeaders, GitHubContracts2.Orgs.Copilot.Billing.Seats.Reply.Get> {
        try await self.contract.orgs.copilot.billing.seats.get(org: self.org, GitHubContracts2.Orgs.Copilot.Billing.Seats.Request.GetQuery(page: page, perPage: perPage))
    }
}
