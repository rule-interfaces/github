public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Enterprise {
    public struct CodeSecurity: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise {
    public var codeSecurity: GitHub.Path.Enterprise.CodeSecurity { .init(contract: contract, enterprise: enterprise) }
}
