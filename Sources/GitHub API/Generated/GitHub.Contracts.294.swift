public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Enterprise {
    public struct Dependabot: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise {
    public var dependabot: GitHub.Path.Enterprise.Dependabot { .init(contract: contract, enterprise: enterprise) }
}
