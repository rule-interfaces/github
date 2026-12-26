public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Enterprise {
    public struct Actions: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise {
    public var actions: GitHub.Path.Enterprise.Actions { .init(contract: contract, enterprise: enterprise) }
}
