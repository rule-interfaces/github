public import Git
public import IETF_RFC_3339
public import IETF_RFC_3986
import Product_Macro

extension GitHub.API.Repository {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    @Memberwise
    public struct Metadata: Equatable, Hashable, Sendable {
        public let id: ID
        public let node: String
        public let name: Name
        public let slug: Slug
        public let owner: GitHub.API.Owner.Summary
        public let html: IETF.RFC.`3986`.URI
        public let url: IETF.RFC.`3986`.URI
        public let homepage: IETF.RFC.`3986`.URI?
        public let description: String?
        public let isPrivate: Bool
        public let isFork: Bool
        public let isArchived: Bool
        public let isDisabled: Bool
        public let isTemplate: Bool
        public let hasIssues: Bool
        public let hasProjects: Bool
        public let hasDownloads: Bool
        public let hasWiki: Bool
        public let hasPages: Bool
        public let isForkable: Bool
        public let language: GitHub.API.Language?
        public let visibility: Visibility
        public let branch: Git.Branch
        public let topics: [String]
        public let license: License?
        public let stargazers: UInt64
        public let forks: UInt64
        public let issues: UInt64
        public let watchers: UInt64
        public let size: UInt64
        public let created: IETF.RFC.`3339`.DateTime
        public let updated: IETF.RFC.`3339`.DateTime
        public let pushed: IETF.RFC.`3339`.DateTime?
        @Default(nil)
        public let security: Security?
        @Default(nil)
        public let parent: Slug?
    }
}
