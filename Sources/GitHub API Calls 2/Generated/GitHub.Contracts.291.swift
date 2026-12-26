public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types

extension GitHub.Path.Repos.Item.SecretScanning {
    public struct Alert: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let alertNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.SecretScanning {
    public func alert(_ alertNumber: Int64) -> GitHub.Path.Repos.Item.SecretScanning.Alert { .init(contract: contract, owner: owner, repo: repo, alertNumber: alertNumber) }
}

extension GitHub.Path.Repos.Item.SecretScanning.Alert {
    public func get(hideSecret: Bool? = nil) async throws(GitHub.Failure) -> GitHub.SecretScanningAlertWithMetadata {
        try await self.contract.repos.secretScanning.alerts.get(
            owner: self.owner,
            repo: self.repo,
            alertNumber: self.alertNumber,
            GitHubContracts7.Repos.SecretScanning.Alerts.Request.GetQuery(hideSecret: hideSecret)
        )
    }

    public func update(
        state: GitHubContracts7.Repos.SecretScanning.Alerts.Request.Update.State? = nil,
        resolution: GitHubContracts7.Repos.SecretScanning.Alerts.Request.Update.Resolution? = nil,
        resolutionComment: Swift.String? = nil,
        assignee: Swift.String? = nil,
        validity: GitHubContracts7.Repos.SecretScanning.Alerts.Request.Update.Validity? = nil
    ) async throws(GitHub.Failure) -> GitHub.SecretScanningAlertWithMetadata {
        try await self.contract.repos.secretScanning.alerts.update(
            owner: self.owner,
            repo: self.repo,
            alertNumber: self.alertNumber,
            GitHubContracts7.Repos.SecretScanning.Alerts.Request.Update(state: state, resolution: resolution, resolutionComment: resolutionComment, assignee: assignee, validity: validity)
        )
    }
}
