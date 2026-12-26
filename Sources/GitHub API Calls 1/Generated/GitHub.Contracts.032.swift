public import GitHub
import GitHub_API_Contracts_8
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.App {
    public struct InstallationRequests: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.App {
    public var installationRequests: GitHub.Path.App.InstallationRequests { .init(contract: contract) }
}

extension GitHub.Path.App.InstallationRequests {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.IntegrationInstallationRequest] {
        try await self.contract.app.installationRequests.list(GitHubContracts8.App.InstallationRequests.Request.ListQuery(perPage: perPage, page: page))
    }
}
