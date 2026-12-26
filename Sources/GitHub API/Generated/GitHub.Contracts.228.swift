public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Users.Item.Project {
    public struct Views: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
        package let projectNumber: Int64
    }
}

extension GitHub.Path.Users.Item.Project {
    public var views: GitHub.Path.Users.Item.Project.Views { .init(contract: contract, username: username, projectNumber: projectNumber) }
}
