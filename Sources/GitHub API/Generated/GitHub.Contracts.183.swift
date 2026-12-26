public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.User {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let userId: Swift.String
    }
}

extension GitHub.Path.User {
    public func callAsFunction(_ userId: Swift.String) -> GitHub.Path.User.Item { .init(contract: contract, userId: userId) }
}
