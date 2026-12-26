public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path {
    public struct Enterprise: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path {
    public func enterprise(_ enterprise: Swift.String) -> GitHub.Path.Enterprise { .init(contract: contract, enterprise: enterprise) }
}
