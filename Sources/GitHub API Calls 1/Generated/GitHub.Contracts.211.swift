public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Copilot.CodingAgent {
    public struct Permissions: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Copilot.CodingAgent {
    public var permissions: GitHub.Path.Orgs.Item.Copilot.CodingAgent.Permissions { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Copilot.CodingAgent.Permissions {
    public func get() async throws(GitHub.Failure) -> GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Reply.Get {
        try await self.contract.orgs.copilot.codingAgent.permissions.get(org: self.org)
    }

    public func replace(enabledRepositories: GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Request.Replace.EnabledRepositories) async throws(GitHub.Failure) {
        try await self.contract.orgs.copilot.codingAgent.permissions.replace(
            org: self.org,
            GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Request.Replace(enabledRepositories: enabledRepositories)
        )
    }
}
