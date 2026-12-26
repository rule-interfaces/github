public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.CodeScanning.Alert.Autofix {
    public struct Commits: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let alertNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.CodeScanning.Alert.Autofix {
    public var commits: GitHub.Path.Repos.Item.CodeScanning.Alert.Autofix.Commits { .init(contract: contract, owner: owner, repo: repo, alertNumber: alertNumber) }
}

extension GitHub.Path.Repos.Item.CodeScanning.Alert.Autofix.Commits {
    public func create(targetRef: Swift.String? = nil, message: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.CodeScanningAutofixCommitsResponse {
        try await self.contract.repos.codeScanning.alerts.autofix.commits.create(
            owner: self.owner,
            repo: self.repo,
            alertNumber: self.alertNumber,
            GitHubContracts5.Repos.CodeScanning.Alerts.Autofix.Commits.Request.Create(targetRef: targetRef, message: message)
        )
    }
}
