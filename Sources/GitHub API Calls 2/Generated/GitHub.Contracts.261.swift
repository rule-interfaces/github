public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item {
    public struct PlanningStatuses: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var planningStatuses: GitHub.Path.Repos.Item.PlanningStatuses { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.PlanningStatuses {
    public func list() async throws(GitHub.Failure) -> [GitHub.PlanningStatus] { try await self.contract.repos.planningStatuses.list(owner: self.owner, repo: self.repo) }
}
