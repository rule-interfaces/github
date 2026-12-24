#if Identity
    public import Git
    public import GitHub_API
    public import Time

    extension GitHub.Workflow {
        // UNFROZEN: GitHub's token holds more claims; more of them may be read.
        public struct Identity: Hashable, Sendable {
            public let repository: GitHub.Repository.Slug
            public let ref: Git.Ref.Name
            public let workflow: GitHub.Workflow.Reference
            public let expires: Time.Instant
        }
    }

    extension GitHub.Workflow.Identity {
        public static let issuer = "https://token.actions.githubusercontent.com"
    }
#endif
