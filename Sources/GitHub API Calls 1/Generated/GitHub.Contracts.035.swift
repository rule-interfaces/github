public import GitHub
import GitHub_API_Contracts_8
public import GitHub_Types

extension GitHub.Path.App.Installation {
    public struct Suspended: Sendable {
        package let contract: GitHubContracts.API
        package let installationId: Int64
    }
}

extension GitHub.Path.App.Installation {
    public var suspended: GitHub.Path.App.Installation.Suspended { .init(contract: contract, installationId: installationId) }
}

extension GitHub.Path.App.Installation.Suspended {
    public func replace() async throws(GitHub.Failure) { try await self.contract.app.installations.suspended.replace(installationId: self.installationId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.app.installations.suspended.delete(installationId: self.installationId) }
}
