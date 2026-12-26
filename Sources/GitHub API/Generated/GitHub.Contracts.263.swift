public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Enterprise.Actions {
    public struct Cache: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise.Actions {
    public var cache: GitHub.Path.Enterprise.Actions.Cache { .init(contract: contract, enterprise: enterprise) }
}
