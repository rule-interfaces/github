public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Users.Item.Settings {
    public struct Billing: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item.Settings {
    public var billing: GitHub.Path.Users.Item.Settings.Billing { .init(contract: contract, username: username) }
}
