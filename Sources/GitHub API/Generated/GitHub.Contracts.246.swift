public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Users.ItemStep {
    public struct Project: Sendable {
        package let contract: GitHubContracts.API
        package let userId: Swift.String
        package let projectNumber: Int64
    }
}

extension GitHub.Path.Users.ItemStep {
    public func project(_ projectNumber: Int64) -> GitHub.Path.Users.ItemStep.Project { .init(contract: contract, userId: userId, projectNumber: projectNumber) }
}

extension GitHub.Path.Users.ItemStep.Project {
    public func views(
        name: Swift.String,
        layout: GitHubContracts10.Users.ProjectsV2.Request.ViewsProjectNumber.Layout,
        filter: Swift.String? = nil,
        visibleFields: [Int64]? = nil,
        sortBy: [[GitHubContracts10.Users.ProjectsV2.Request.ViewsProjectNumber.SortBy]]? = nil,
        groupBy: [Int64]? = nil,
        verticalGroupBy: [Int64]? = nil
    ) async throws(GitHub.Failure) -> GitHub.ProjectsV2View {
        try await self.contract.users.projectsV2.viewsProjectNumber(
            userId: self.userId,
            projectNumber: self.projectNumber,
            GitHubContracts10.Users.ProjectsV2.Request.ViewsProjectNumber(
                name: name,
                layout: layout,
                filter: filter,
                visibleFields: visibleFields,
                sortBy: sortBy,
                groupBy: groupBy,
                verticalGroupBy: verticalGroupBy
            )
        )
    }
}
