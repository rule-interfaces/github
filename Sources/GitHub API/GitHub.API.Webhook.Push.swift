public import Git
import JSON

extension GitHub.API.Webhook {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Push: Equatable, Hashable, Sendable {
        public let ref: Git.Ref.Name
        public let after: String
        public let repository: GitHub.API.Repository.Slug
        public let `private`: Bool
        public let branch: Git.Branch

        public init(ref: Git.Ref.Name, after: String, repository: GitHub.API.Repository.Slug, private: Bool, branch: Git.Branch) {
            self.ref = ref
            self.after = after
            self.repository = repository
            self.private = `private`
            self.branch = branch
        }
    }
}

extension GitHub.API.Webhook.Push {
    public var isDefault: Bool { ref.description == "refs/heads/\(branch)" }
}

extension GitHub.API.Webhook.Push {
    public init?(_ body: [UInt8]) {
        guard let json = GitHub.API.Webhook.json(body), let repository = GitHub.API.Webhook.repository(json),
            let ref = Git.Ref.Name(rawValue: String(json["ref"])),
            let branch = Git.Branch(rawValue: String(json["repository"]["default_branch"]))
        else { return nil }
        self.init(
            ref: ref,
            after: String(json["after"]),
            repository: repository,
            private: Bool(json["repository"]["private"]) ?? true,
            branch: branch
        )
    }
}
