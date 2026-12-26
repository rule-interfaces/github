public import GitHub

extension GitHub.Path.Orgs.Item.SecurityManagers {
    public struct Teams: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.SecurityManagers {
    public var teams: GitHub.Path.Orgs.Item.SecurityManagers.Teams { .init(contract: contract, org: org) }
}
