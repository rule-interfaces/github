public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeChangedIssueEvent: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var url: Swift.String
        public var actor: GitHub.SimpleUser
        public var event: Swift.String
        public var createdAt: Swift.String
        public var commitId: Swift.String?
        public var commitUrl: Swift.String?
        public var performedViaGithubApp: GitHub.NullableIntegration?
        public var issueType: GitHub.IssueTypeWebhook?
        public var prevIssueType: GitHub.IssueTypeWebhook?
        public var intent: GitHub.NullableIssueEventIntent?

        public init(
            id: Int64,
            nodeId: Swift.String,
            url: Swift.String,
            actor: GitHub.SimpleUser,
            event: Swift.String,
            createdAt: Swift.String,
            commitId: Swift.String? = nil,
            commitUrl: Swift.String? = nil,
            performedViaGithubApp: GitHub.NullableIntegration? = nil,
            issueType: GitHub.IssueTypeWebhook? = nil,
            prevIssueType: GitHub.IssueTypeWebhook? = nil,
            intent: GitHub.NullableIssueEventIntent? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.url = url
            self.actor = actor
            self.event = event
            self.createdAt = createdAt
            self.commitId = commitId
            self.commitUrl = commitUrl
            self.performedViaGithubApp = performedViaGithubApp
            self.issueType = issueType
            self.prevIssueType = prevIssueType
            self.intent = intent
        }
    }
}
