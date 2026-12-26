public import GitHub

extension GitHub.Path.Organizations {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Organizations {
    public func callAsFunction(_ org: Swift.String) -> GitHub.Path.Organizations.Item { .init(contract: contract, org: org) }
}

extension GitHub.Path.Organizations.Item {
    public struct Actions: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Organizations.Item {
    public var actions: GitHub.Path.Organizations.Item.Actions { .init(contract: contract, org: org) }
}
