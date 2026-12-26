public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct CodeSecurityConfiguration: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var codeSecurityConfiguration: GitHub.Path.Repos.Item.CodeSecurityConfiguration { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.CodeSecurityConfiguration {
    public func get() async throws(GitHub.Failure) -> GitHub.CodeSecurityConfigurationForRepository? {
        try await self.contract.repos.codeSecurityConfiguration.get(owner: self.owner, repo: self.repo).body
    }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.CodeSecurityConfigurationForRepository?> {
        try await self.contract.repos.codeSecurityConfiguration.get(owner: self.owner, repo: self.repo)
    }
}
