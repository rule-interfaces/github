public import GitHub

extension GitHub.Path.Orgs.Item {
    public struct Dependabot: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var dependabot: GitHub.Path.Orgs.Item.Dependabot { .init(contract: contract, org: org) }
}
