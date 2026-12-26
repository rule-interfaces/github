public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.User.Item {
    public struct Project: Sendable {
        package let contract: GitHubContracts.API
        package let userId: Swift.String
        package let projectNumber: Int64
    }
}

extension GitHub.Path.User.Item {
    public func project(_ projectNumber: Int64) -> GitHub.Path.User.Item.Project { .init(contract: contract, userId: userId, projectNumber: projectNumber) }
}

extension GitHub.Path.User.Item.Project {
    public func drafts(title: Swift.String, body: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.ProjectsV2ItemSimple {
        try await self.contract.user.projectsV2.drafts(userId: self.userId, projectNumber: self.projectNumber, GitHubContracts10.User.ProjectsV2.Request.Drafts(title: title, body: body))
    }
}
