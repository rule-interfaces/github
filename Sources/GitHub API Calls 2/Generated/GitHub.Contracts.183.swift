public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types

extension GitHub.Path.Repos.Item.Copilot.CloudAgent {
    public struct Configuration: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Copilot.CloudAgent {
    public var configuration: GitHub.Path.Repos.Item.Copilot.CloudAgent.Configuration { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Copilot.CloudAgent.Configuration {
    public func get() async throws(GitHub.Failure) -> GitHubContracts5.Repos.Copilot.CloudAgent.Configuration.Reply.Get {
        try await self.contract.repos.copilot.cloudAgent.configuration.get(owner: self.owner, repo: self.repo)
    }
}
