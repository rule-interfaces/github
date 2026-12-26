public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Project {
    public struct Views: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let projectNumber: Int64
    }
}

extension GitHub.Path.Orgs.Item.Project {
    public var views: GitHub.Path.Orgs.Item.Project.Views { .init(contract: contract, org: org, projectNumber: projectNumber) }
}

extension GitHub.Path.Orgs.Item.Project.Views {
    public func create(
        name: Swift.String,
        layout: GitHubContracts3.Orgs.ProjectsV2.Views.Request.Create.Layout,
        filter: Swift.String? = nil,
        visibleFields: [Int64]? = nil,
        sortBy: [[GitHubContracts3.Orgs.ProjectsV2.Views.Request.Create.SortBy]]? = nil,
        groupBy: [Int64]? = nil,
        verticalGroupBy: [Int64]? = nil
    ) async throws(GitHub.Failure) -> GitHub.ProjectsV2View {
        try await self.contract.orgs.projectsV2.views.create(
            org: self.org,
            projectNumber: self.projectNumber,
            GitHubContracts3.Orgs.ProjectsV2.Views.Request.Create(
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
