public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.User {
    public struct Installation: Sendable {
        package let contract: GitHubContracts.API
        package let installationId: Int64
    }
}

extension GitHub.Path.User {
    public func installation(_ installationId: Int64) -> GitHub.Path.User.Installation { .init(contract: contract, installationId: installationId) }
}
