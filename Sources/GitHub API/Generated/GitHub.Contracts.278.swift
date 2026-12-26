public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Enterprise.Copilot {
    public struct Metrics: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise.Copilot {
    public var metrics: GitHub.Path.Enterprise.Copilot.Metrics { .init(contract: contract, enterprise: enterprise) }
}
