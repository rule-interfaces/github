public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Users.Item {
    public struct Attestations: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item {
    public var attestations: GitHub.Path.Users.Item.Attestations { .init(contract: contract, username: username) }
}
