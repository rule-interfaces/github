public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Enterprise {
    public struct Copilot: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise {
    public var copilot: GitHub.Path.Enterprise.Copilot { .init(contract: contract, enterprise: enterprise) }
}
