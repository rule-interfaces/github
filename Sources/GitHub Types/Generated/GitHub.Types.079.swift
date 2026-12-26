public import GitHub
public import GitHub_Types_2
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemilestonedIssueEvent: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var url: Swift.String
        public var actor: GitHub.SimpleUser
        public var event: Swift.String
        public var createdAt: Swift.String
        public var milestone: GitHub.DemilestonedIssueEvent.Milestone
        public var commitId: Swift.String?
        public var commitUrl: Swift.String?
        public var performedViaGithubApp: GitHub.NullableIntegration?

        public init(
            id: Int64,
            nodeId: Swift.String,
            url: Swift.String,
            actor: GitHub.SimpleUser,
            event: Swift.String,
            createdAt: Swift.String,
            milestone: GitHub.DemilestonedIssueEvent.Milestone,
            commitId: Swift.String? = nil,
            commitUrl: Swift.String? = nil,
            performedViaGithubApp: GitHub.NullableIntegration? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.url = url
            self.actor = actor
            self.event = event
            self.createdAt = createdAt
            self.milestone = milestone
            self.commitId = commitId
            self.commitUrl = commitUrl
            self.performedViaGithubApp = performedViaGithubApp
        }
    }
}

extension GitHub.DemilestonedIssueEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Milestone: Hashable, Sendable, JSON.Coded {
        public var title: Swift.String

        public init(title: Swift.String) {
            self.title = title
        }
    }
}
