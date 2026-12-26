public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Docker {
    public struct Conflicts: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Docker {
    public var conflicts: GitHub.Path.Orgs.Item.Docker.Conflicts { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Docker.Conflicts {
    public func list() async throws(GitHub.Failure) -> [GitHub.Package] { try await self.contract.orgs.docker.conflicts.list(org: self.org) }
}
