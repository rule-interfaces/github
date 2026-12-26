public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item {
    public struct InteractionLimits: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var interactionLimits: GitHub.Path.Orgs.Item.InteractionLimits { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.InteractionLimits {
    public func get() async throws(GitHub.Failure) -> GitHubContracts2.Orgs.InteractionLimits.Reply.Get { try await self.contract.orgs.interactionLimits.get(org: self.org) }

    public func replace(
        limit: GitHubContracts2.Orgs.InteractionLimits.Request.Replace.Limit,
        expiry: GitHubContracts2.Orgs.InteractionLimits.Request.Replace.Expiry? = nil
    ) async throws(GitHub.Failure) -> GitHub.InteractionLimitResponse {
        try await self.contract.orgs.interactionLimits.replace(org: self.org, GitHubContracts2.Orgs.InteractionLimits.Request.Replace(limit: limit, expiry: expiry))
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.interactionLimits.delete(org: self.org) }
}
