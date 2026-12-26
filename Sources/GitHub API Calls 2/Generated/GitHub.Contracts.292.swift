public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.SecretScanning.Alert {
    public struct Locations: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let alertNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.SecretScanning.Alert {
    public var locations: GitHub.Path.Repos.Item.SecretScanning.Alert.Locations { .init(contract: contract, owner: owner, repo: repo, alertNumber: alertNumber) }
}

extension GitHub.Path.Repos.Item.SecretScanning.Alert.Locations {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.SecretScanningLocation] {
        try await self.contract.repos.secretScanning.alerts.locations.list(
            owner: self.owner,
            repo: self.repo,
            alertNumber: self.alertNumber,
            GitHubContracts7.Repos.SecretScanning.Alerts.Locations.Request.ListQuery(page: page, perPage: perPage)
        ).body
    }

    public func listReply(
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.SecretScanning.Alerts.Locations.Reply.ListHeaders, [GitHub.SecretScanningLocation]> {
        try await self.contract.repos.secretScanning.alerts.locations.list(
            owner: self.owner,
            repo: self.repo,
            alertNumber: self.alertNumber,
            GitHubContracts7.Repos.SecretScanning.Alerts.Locations.Request.ListQuery(page: page, perPage: perPage)
        )
    }
}
