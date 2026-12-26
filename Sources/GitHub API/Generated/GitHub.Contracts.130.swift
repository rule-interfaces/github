public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.User.Docker {
    public struct Conflicts: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User.Docker {
    public var conflicts: GitHub.Path.User.Docker.Conflicts { .init(contract: contract) }
}

extension GitHub.Path.User.Docker.Conflicts {
    public func list() async throws(GitHub.Failure) -> [GitHub.Package] { try await self.contract.user.docker.conflicts.list() }
}
