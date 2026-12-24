#if Identity
    public import Git
    public import GitHub_API
    public import Time

    extension GitHub.API.Workflow {
        // UNFROZEN: GitHub's token holds more claims; more of them may be read.
        public struct Identity: Hashable, Sendable {
            public let repository: GitHub.API.Repository.Slug
            public let ref: Git.Ref.Name
            public let workflow: GitHub.API.Workflow.Reference
            public let expires: Time.Instant
        }
    }

    extension GitHub.API.Workflow.Identity {
        public static let issuer = "https://token.actions.githubusercontent.com"
    }
#endif
