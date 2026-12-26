public import Coder
public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_2
public import IETF_RFC_3339

extension GitHub.Path.Repos.Item {
    public struct Milestone: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let milestoneNumber: Int64
    }
}

extension GitHub.Path.Repos.Item {
    public func milestone(_ milestoneNumber: Int64) -> GitHub.Path.Repos.Item.Milestone { .init(contract: contract, owner: owner, repo: repo, milestoneNumber: milestoneNumber) }
}

extension GitHub.Path.Repos.Item.Milestone {
    public func get() async throws(GitHub.Failure) -> GitHub.Milestone { try await self.contract.repos.milestones.get(owner: self.owner, repo: self.repo, milestoneNumber: self.milestoneNumber) }

    public func update(
        title: Swift.String? = nil,
        state: GitHubContracts6.Repos.Milestones.Request.Update.State? = nil,
        description: Swift.String? = nil,
        dueOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(GitHub.Failure) -> GitHub.Milestone {
        try await self.contract.repos.milestones.update(
            owner: self.owner,
            repo: self.repo,
            milestoneNumber: self.milestoneNumber,
            GitHubContracts6.Repos.Milestones.Request.Update(title: title, state: state, description: description, dueOn: dueOn)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.milestones.delete(owner: self.owner, repo: self.repo, milestoneNumber: self.milestoneNumber) }
}
