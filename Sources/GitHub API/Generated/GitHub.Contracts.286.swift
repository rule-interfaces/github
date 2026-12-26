public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Enterprise.Copilot.Metrics.Reports {
    public struct Users28Day: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise.Copilot.Metrics.Reports {
    public var users28Day: GitHub.Path.Enterprise.Copilot.Metrics.Reports.Users28Day { .init(contract: contract, enterprise: enterprise) }
}
