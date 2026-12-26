public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types

extension GitHub.Path.Repos.Item.CodeScanning {
    public struct Alert: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let alertNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.CodeScanning {
    public func alert(_ alertNumber: Int64) -> GitHub.Path.Repos.Item.CodeScanning.Alert { .init(contract: contract, owner: owner, repo: repo, alertNumber: alertNumber) }
}

extension GitHub.Path.Repos.Item.CodeScanning.Alert {
    public func get() async throws(GitHub.Failure) -> GitHub.CodeScanningAlert {
        try await self.contract.repos.codeScanning.alerts.get(owner: self.owner, repo: self.repo, alertNumber: self.alertNumber)
    }

    public func update(
        state: GitHubContracts5.Repos.CodeScanning.Alerts.Request.Update.State? = nil,
        dismissedReason: GitHubContracts5.Repos.CodeScanning.Alerts.Request.Update.DismissedReason? = nil,
        dismissedComment: Swift.String? = nil,
        createRequest: Bool? = nil,
        assignees: [Swift.String]? = nil
    ) async throws(GitHub.Failure) -> GitHub.CodeScanningAlert {
        try await self.contract.repos.codeScanning.alerts.update(
            owner: self.owner,
            repo: self.repo,
            alertNumber: self.alertNumber,
            GitHubContracts5.Repos.CodeScanning.Alerts.Request.Update(
                state: state,
                dismissedReason: dismissedReason,
                dismissedComment: dismissedComment,
                createRequest: createRequest,
                assignees: assignees
            )
        )
    }
}
