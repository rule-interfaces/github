public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item.Actions {
    public struct RunnerGroup: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let runnerGroupId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Actions {
    public func runnerGroup(_ runnerGroupId: Int64) -> GitHub.Path.Orgs.Item.Actions.RunnerGroup { .init(contract: contract, org: org, runnerGroupId: runnerGroupId) }
}

extension GitHub.Path.Orgs.Item.Actions.RunnerGroup {
    public func get() async throws(GitHub.Failure) -> GitHub.RunnerGroupsOrg { try await self.contract.orgs.actions.runnerGroups.get(org: self.org, runnerGroupId: self.runnerGroupId) }

    public func update(
        name: Swift.String,
        visibility: GitHubContracts1.Orgs.Actions.RunnerGroups.Request.Update.Visibility? = nil,
        allowsPublicRepositories: Bool? = nil,
        restrictedToWorkflows: Bool? = nil,
        selectedWorkflows: [Swift.String]? = nil,
        networkConfigurationId: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHub.RunnerGroupsOrg {
        try await self.contract.orgs.actions.runnerGroups.update(
            org: self.org,
            runnerGroupId: self.runnerGroupId,
            GitHubContracts1.Orgs.Actions.RunnerGroups.Request.Update(
                name: name,
                visibility: visibility,
                allowsPublicRepositories: allowsPublicRepositories,
                restrictedToWorkflows: restrictedToWorkflows,
                selectedWorkflows: selectedWorkflows,
                networkConfigurationId: networkConfigurationId
            )
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.actions.runnerGroups.delete(org: self.org, runnerGroupId: self.runnerGroupId) }
}
