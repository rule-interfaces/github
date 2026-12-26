public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.CodeScanning.Alert {
    public struct Autofix: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let alertNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.CodeScanning.Alert {
    public var autofix: GitHub.Path.Repos.Item.CodeScanning.Alert.Autofix { .init(contract: contract, owner: owner, repo: repo, alertNumber: alertNumber) }
}

extension GitHub.Path.Repos.Item.CodeScanning.Alert.Autofix {
    public func get() async throws(GitHub.Failure) -> GitHub.CodeScanningAutofix {
        try await self.contract.repos.codeScanning.alerts.autofix.get(owner: self.owner, repo: self.repo, alertNumber: self.alertNumber)
    }

    public func create() async throws(GitHub.Failure) -> GitHub.CodeScanningAutofix {
        try await self.contract.repos.codeScanning.alerts.autofix.create(owner: self.owner, repo: self.repo, alertNumber: self.alertNumber).body
    }

    public func createReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.CodeScanningAutofix> {
        try await self.contract.repos.codeScanning.alerts.autofix.create(owner: self.owner, repo: self.repo, alertNumber: self.alertNumber)
    }
}
