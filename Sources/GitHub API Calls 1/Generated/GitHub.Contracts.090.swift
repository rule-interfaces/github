public import GitHub

extension GitHub.Path {
    public struct Orgs: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var orgs: GitHub.Path.Orgs { .init(contract: contract) }
}
