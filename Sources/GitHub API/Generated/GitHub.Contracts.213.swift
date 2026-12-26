public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Users.Item {
    public struct Settings: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item {
    public var settings: GitHub.Path.Users.Item.Settings { .init(contract: contract, username: username) }
}
