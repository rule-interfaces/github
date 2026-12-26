public import GitHub

extension GitHub.Path.Notifications {
    public struct Threads: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.Notifications {
    public var threads: GitHub.Path.Notifications.Threads { .init(contract: contract) }
}
