public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Users {
    public struct ItemStep: Sendable {
        package let contract: GitHubContracts.API
        package let userId: Swift.String
    }
}

extension GitHub.Path.Users {
    public func callAsFunction(_ userId: Swift.String) -> GitHub.Path.Users.ItemStep { .init(contract: contract, userId: userId) }
}
