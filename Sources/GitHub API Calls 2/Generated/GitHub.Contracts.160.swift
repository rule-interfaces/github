public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types

extension GitHub.Path.Repos.Item.Codespaces {
    public struct Machines: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Codespaces {
    public var machines: GitHub.Path.Repos.Item.Codespaces.Machines { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Codespaces.Machines {
    public func list(location: Swift.String? = nil, clientIp: Swift.String? = nil, ref: Swift.String? = nil) async throws(GitHub.Failure) -> GitHubContracts5.Repos.Codespaces.Machines.Reply.List {
        try await self.contract.repos.codespaces.machines.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.Codespaces.Machines.Request.ListQuery(location: location, clientIp: clientIp, ref: ref)
        )
    }
}
