public import GitHub

extension GitHub.Path.Orgs.Item {
    public struct Memberships: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var memberships: GitHub.Path.Orgs.Item.Memberships { .init(contract: contract, org: org) }
}
