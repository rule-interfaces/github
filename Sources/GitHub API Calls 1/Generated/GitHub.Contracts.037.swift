public import GitHub

extension GitHub.Path {
    public struct Apps: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var apps: GitHub.Path.Apps { .init(contract: contract) }
}

extension GitHub.Path {
    public struct Assignments: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var assignments: GitHub.Path.Assignments { .init(contract: contract) }
}
