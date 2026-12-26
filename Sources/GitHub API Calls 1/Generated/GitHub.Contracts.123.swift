public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item.Actions {
    public struct RunnerGroups: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions {
    public var runnerGroups: GitHub.Path.Orgs.Item.Actions.RunnerGroups { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.RunnerGroups {
    public func list(perPage: Int64? = nil, page: Int64? = nil, visibleToRepository: Swift.String? = nil) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.RunnerGroups.Reply.List {
        try await self.contract.orgs.actions.runnerGroups.list(
            org: self.org,
            GitHubContracts1.Orgs.Actions.RunnerGroups.Request.ListQuery(perPage: perPage, page: page, visibleToRepository: visibleToRepository)
        )
    }

    public func create(
        name: Swift.String,
        visibility: GitHubContracts1.Orgs.Actions.RunnerGroups.Request.Create.Visibility? = nil,
        selectedRepositoryIds: [Int64]? = nil,
        runners: [Int64]? = nil,
        allowsPublicRepositories: Bool? = nil,
        restrictedToWorkflows: Bool? = nil,
        selectedWorkflows: [Swift.String]? = nil,
        networkConfigurationId: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHub.RunnerGroupsOrg {
        try await self.contract.orgs.actions.runnerGroups.create(
            org: self.org,
            GitHubContracts1.Orgs.Actions.RunnerGroups.Request.Create(
                name: name,
                visibility: visibility,
                selectedRepositoryIds: selectedRepositoryIds,
                runners: runners,
                allowsPublicRepositories: allowsPublicRepositories,
                restrictedToWorkflows: restrictedToWorkflows,
                selectedWorkflows: selectedWorkflows,
                networkConfigurationId: networkConfigurationId
            )
        )
    }
}
