public import GitHub

extension GitHub.Path.Organizations.Item {
    public struct Settings: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Organizations.Item {
    public var settings: GitHub.Path.Organizations.Item.Settings { .init(contract: contract, org: org) }
}

extension GitHub.Path.Organizations.Item.Settings {
    public struct Billing: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Organizations.Item.Settings {
    public var billing: GitHub.Path.Organizations.Item.Settings.Billing { .init(contract: contract, org: org) }
}
