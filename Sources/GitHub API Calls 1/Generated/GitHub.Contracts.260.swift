public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.InteractionLimits.Pulls {
    public struct CreationCap: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.InteractionLimits.Pulls {
    public var creationCap: GitHub.Path.Orgs.Item.InteractionLimits.Pulls.CreationCap { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.InteractionLimits.Pulls.CreationCap {
    public func get() async throws(GitHub.Failure) -> GitHubContracts2.Orgs.InteractionLimits.Pulls.CreationCap.Reply.Get {
        try await self.contract.orgs.interactionLimits.pulls.creationCap.get(org: self.org)
    }

    public func update(
        enabled: Bool,
        maxOpenPullRequests: Int64? = nil,
        includeDrafts: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.InteractionLimits.Pulls.CreationCap.Reply.Update {
        try await self.contract.orgs.interactionLimits.pulls.creationCap.update(
            org: self.org,
            GitHubContracts2.Orgs.InteractionLimits.Pulls.CreationCap.Request.Update(enabled: enabled, maxOpenPullRequests: maxOpenPullRequests, includeDrafts: includeDrafts)
        )
    }
}
