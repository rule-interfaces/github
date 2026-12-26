public import GitHub

extension GitHub.Path.Orgs.Item {
    public struct Docker: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var docker: GitHub.Path.Orgs.Item.Docker { .init(contract: contract, org: org) }
}
