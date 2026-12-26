public import GitHub

extension GitHub.Path.Orgs.Item {
    public struct CodeSecurity: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var codeSecurity: GitHub.Path.Orgs.Item.CodeSecurity { .init(contract: contract, org: org) }
}
