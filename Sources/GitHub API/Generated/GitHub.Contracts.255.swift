public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path {
    public struct AppStep: Sendable {
        package let contract: GitHubContracts.API
        package let appSlug: Swift.String
    }
}

extension GitHub.Path {
    public func app(_ appSlug: Swift.String) -> GitHub.Path.AppStep { .init(contract: contract, appSlug: appSlug) }
}

extension GitHub.Path.AppStep {
    public func get() async throws(GitHub.Failure) -> GitHub.Integration? { try await self.contract.apps.get(appSlug: self.appSlug) }
}
