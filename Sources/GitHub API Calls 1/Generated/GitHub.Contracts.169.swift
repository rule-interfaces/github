public import GitHub

extension GitHub.Path.Orgs.Item.Artifacts {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let subjectDigest: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Artifacts {
    public func callAsFunction(_ subjectDigest: Swift.String) -> GitHub.Path.Orgs.Item.Artifacts.Item { .init(contract: contract, org: org, subjectDigest: subjectDigest) }
}
