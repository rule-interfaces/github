public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Users.ItemStep {
    public struct ProjectsV2: Sendable {
        package let contract: GitHubContracts.API
        package let userId: Swift.String
    }
}

extension GitHub.Path.Users.ItemStep {
    public var projectsV2: GitHub.Path.Users.ItemStep.ProjectsV2 { .init(contract: contract, userId: userId) }
}
