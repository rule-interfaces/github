public import GitHub

extension GitHub.Path.Orgs.Item.Copilot {
    public struct CodeReview: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Copilot {
    public var codeReview: GitHub.Path.Orgs.Item.Copilot.CodeReview { .init(contract: contract, org: org) }
}
