public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Users.Item.Attestations {
    public struct Digest: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item.Attestations {
    public var digest: GitHub.Path.Users.Item.Attestations.Digest { .init(contract: contract, username: username) }
}
