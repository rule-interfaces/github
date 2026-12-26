public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Enterprise.Copilot.Metrics.Reports {
    public struct Enterprise28Day: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise.Copilot.Metrics.Reports {
    public var enterprise28Day: GitHub.Path.Enterprise.Copilot.Metrics.Reports.Enterprise28Day { .init(contract: contract, enterprise: enterprise) }
}
