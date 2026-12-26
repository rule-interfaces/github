public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Users.Item.Events {
    public struct Orgs: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item.Events {
    public var orgs: GitHub.Path.Users.Item.Events.Orgs { .init(contract: contract, username: username) }
}
