public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.CodeScanning.Alert {
    public struct Instances: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let alertNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.CodeScanning.Alert {
    public var instances: GitHub.Path.Repos.Item.CodeScanning.Alert.Instances { .init(contract: contract, owner: owner, repo: repo, alertNumber: alertNumber) }
}

extension GitHub.Path.Repos.Item.CodeScanning.Alert.Instances {
    public func list(page: Int64? = nil, perPage: Int64? = nil, ref: Swift.String? = nil, pr: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.CodeScanningAlertInstanceList] {
        try await self.contract.repos.codeScanning.alerts.instances.list(
            owner: self.owner,
            repo: self.repo,
            alertNumber: self.alertNumber,
            GitHubContracts5.Repos.CodeScanning.Alerts.Instances.Request.ListQuery(page: page, perPage: perPage, ref: ref, pr: pr)
        )
    }
}
