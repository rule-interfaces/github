public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Enterprise.Copilot.Metrics {
    public struct Reports: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise.Copilot.Metrics {
    public var reports: GitHub.Path.Enterprise.Copilot.Metrics.Reports { .init(contract: contract, enterprise: enterprise) }
}
