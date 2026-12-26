public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Users.Item {
    public struct Docker: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item {
    public var docker: GitHub.Path.Users.Item.Docker { .init(contract: contract, username: username) }
}
