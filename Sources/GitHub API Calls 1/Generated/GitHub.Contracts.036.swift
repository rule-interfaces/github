public import GitHub

extension GitHub.Path {
    public struct AppManifests: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var appManifests: GitHub.Path.AppManifests { .init(contract: contract) }
}

extension GitHub.Path {
    public struct Applications: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var applications: GitHub.Path.Applications { .init(contract: contract) }
}
