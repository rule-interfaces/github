public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.Users.Item.Docker {
    public struct Conflicts: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item.Docker {
    public var conflicts: GitHub.Path.Users.Item.Docker.Conflicts { .init(contract: contract, username: username) }
}

extension GitHub.Path.Users.Item.Docker.Conflicts {
    public func list() async throws(GitHub.Failure) -> [GitHub.Package] { try await self.contract.users.docker.conflicts.list(username: self.username) }
}
