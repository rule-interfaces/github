public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.User.Item {
    public struct ProjectsV2: Sendable {
        package let contract: GitHubContracts.API
        package let userId: Swift.String
    }
}

extension GitHub.Path.User.Item {
    public var projectsV2: GitHub.Path.User.Item.ProjectsV2 { .init(contract: contract, userId: userId) }
}
