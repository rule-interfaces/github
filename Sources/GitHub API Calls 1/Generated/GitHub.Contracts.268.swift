public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Members.Item {
    public struct Copilot: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let username: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Members.Item {
    public var copilot: GitHub.Path.Orgs.Item.Members.Item.Copilot { .init(contract: contract, org: org, username: username) }
}

extension GitHub.Path.Orgs.Item.Members.Item.Copilot {
    public func get() async throws(GitHub.Failure) -> GitHub.CopilotSeatDetails { try await self.contract.orgs.members.copilot.get(org: self.org, username: self.username) }
}
