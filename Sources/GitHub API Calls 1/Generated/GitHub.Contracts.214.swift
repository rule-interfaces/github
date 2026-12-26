public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Copilot {
    public struct ContentExclusion: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Copilot {
    public var contentExclusion: GitHub.Path.Orgs.Item.Copilot.ContentExclusion { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Copilot.ContentExclusion {
    public func get() async throws(GitHub.Failure) -> [Swift.String: [Swift.String]] { try await self.contract.orgs.copilot.contentExclusion.get(org: self.org) }

    public func replace(
        _ request: [Swift.String: [GitHubContracts2.Orgs.Copilot.ContentExclusion.Request.ReplaceBody]]
    ) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.Copilot.ContentExclusion.Reply.Replace {
        try await self.contract.orgs.copilot.contentExclusion.replace(org: self.org, request)
    }
}
