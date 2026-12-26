public import GitHub

extension GitHub.Path.Orgs.Item {
    public struct CodeScanning: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var codeScanning: GitHub.Path.Orgs.Item.CodeScanning { .init(contract: contract, org: org) }
}
