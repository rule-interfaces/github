public import GitHub

extension GitHub.Path {
    public struct Installation: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var installation: GitHub.Path.Installation { .init(contract: contract) }
}
