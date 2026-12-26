public import GitHub

extension GitHub.Path.App {
    public struct Hook: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.App {
    public var hook: GitHub.Path.App.Hook { .init(contract: contract) }
}
