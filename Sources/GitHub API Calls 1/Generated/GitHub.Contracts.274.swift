public import GitHub

extension GitHub.Path.Orgs.Item.OrganizationRoles {
    public struct Teams: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.OrganizationRoles {
    public var teams: GitHub.Path.Orgs.Item.OrganizationRoles.Teams { .init(contract: contract, org: org) }
}
