public import GitHub

extension GitHub.Path.Orgs.Item.Copilot {
    public struct CodingAgent: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Copilot {
    public var codingAgent: GitHub.Path.Orgs.Item.Copilot.CodingAgent { .init(contract: contract, org: org) }
}
