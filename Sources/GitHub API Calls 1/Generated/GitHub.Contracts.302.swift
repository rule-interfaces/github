public import GitHub

extension GitHub.Path.Orgs.Item {
    public struct SecretScanning: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var secretScanning: GitHub.Path.Orgs.Item.SecretScanning { .init(contract: contract, org: org) }
}
