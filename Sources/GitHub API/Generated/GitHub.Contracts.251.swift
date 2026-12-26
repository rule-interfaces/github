public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path {
    public struct Client: Sendable {
        package let contract: GitHubContracts.API
        package let clientId: Swift.String
    }
}

extension GitHub.Path {
    public func client(_ clientId: Swift.String) -> GitHub.Path.Client { .init(contract: contract, clientId: clientId) }
}
