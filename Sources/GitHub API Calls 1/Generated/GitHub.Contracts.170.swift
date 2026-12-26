public import GitHub

extension GitHub.Path.Orgs.Item.Artifacts.Item {
    public struct Metadata: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let subjectDigest: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Artifacts.Item {
    public var metadata: GitHub.Path.Orgs.Item.Artifacts.Item.Metadata { .init(contract: contract, org: org, subjectDigest: subjectDigest) }
}
