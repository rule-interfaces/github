public import GitHub
public import GitHub_Types_2
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReviewDismissedIssueEvent: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var url: Swift.String
        public var actor: GitHub.SimpleUser
        public var event: Swift.String
        public var createdAt: Swift.String
        public var dismissedReview: GitHub.ReviewDismissedIssueEvent.DismissedReview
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
            dismissedReview: GitHub.ReviewDismissedIssueEvent.DismissedReview,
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
            self.dismissedReview = dismissedReview
            self.commitId = commitId
            self.commitUrl = commitUrl
            self.performedViaGithubApp = performedViaGithubApp
        }
    }
}

extension GitHub.ReviewDismissedIssueEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DismissedReview: Hashable, Sendable, JSON.Coded {
        public var state: Swift.String
        public var reviewId: Int64
        public var dismissalMessage: Swift.String?
        public var dismissalCommitId: Swift.String?

        public init(state: Swift.String, reviewId: Int64, dismissalMessage: Swift.String? = nil, dismissalCommitId: Swift.String? = nil) {
            self.state = state
            self.reviewId = reviewId
            self.dismissalMessage = dismissalMessage
            self.dismissalCommitId = dismissalCommitId
        }
    }
}
