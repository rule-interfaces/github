public import GitHub
public import GitHub_Types_2
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReviewRequestRemovedIssueEvent: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var url: Swift.String
        public var actor: GitHub.SimpleUser
        public var event: Swift.String
        public var createdAt: Swift.String
        public var reviewRequester: GitHub.SimpleUser
        public var commitId: Swift.String?
        public var commitUrl: Swift.String?
        public var performedViaGithubApp: GitHub.NullableIntegration?
        public var requestedTeam: GitHub.Team?
        public var requestedReviewer: GitHub.SimpleUser?

        public init(
            id: Int64,
            nodeId: Swift.String,
            url: Swift.String,
            actor: GitHub.SimpleUser,
            event: Swift.String,
            createdAt: Swift.String,
            reviewRequester: GitHub.SimpleUser,
            commitId: Swift.String? = nil,
            commitUrl: Swift.String? = nil,
            performedViaGithubApp: GitHub.NullableIntegration? = nil,
            requestedTeam: GitHub.Team? = nil,
            requestedReviewer: GitHub.SimpleUser? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.url = url
            self.actor = actor
            self.event = event
            self.createdAt = createdAt
            self.reviewRequester = reviewRequester
            self.commitId = commitId
            self.commitUrl = commitUrl
            self.performedViaGithubApp = performedViaGithubApp
            self.requestedTeam = requestedTeam
            self.requestedReviewer = requestedReviewer
        }
    }
}
