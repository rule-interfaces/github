public import GitHub

extension GitHub.Path.Orgs.Item.OrganizationRoles {
    public struct Users: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.OrganizationRoles {
    public var users: GitHub.Path.Orgs.Item.OrganizationRoles.Users { .init(contract: contract, org: org) }
}
