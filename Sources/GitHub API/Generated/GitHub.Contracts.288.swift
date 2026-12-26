public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Enterprise.Copilot {
    public struct Policies: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise.Copilot {
    public var policies: GitHub.Path.Enterprise.Copilot.Policies { .init(contract: contract, enterprise: enterprise) }
}
