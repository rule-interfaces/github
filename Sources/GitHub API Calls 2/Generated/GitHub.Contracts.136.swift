public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types

extension GitHub.Path.Repos.Item.CodeScanning {
    public struct AgenticAutofixes: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.CodeScanning {
    public var agenticAutofixes: GitHub.Path.Repos.Item.CodeScanning.AgenticAutofixes { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.CodeScanning.AgenticAutofixes {
    public func create(alertNumbers: [Int64]) async throws(GitHub.Failure) {
        try await self.contract.repos.codeScanning.agenticAutofixes.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.CodeScanning.AgenticAutofixes.Request.Create(alertNumbers: alertNumbers)
        )
    }
}
