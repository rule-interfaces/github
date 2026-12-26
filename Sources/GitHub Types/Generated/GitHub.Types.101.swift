public import GitHub
public import GitHub_Types_2
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimelineLineCommentedEvent: Hashable, Sendable, JSON.Coded {
        public var event: Swift.String?
        public var nodeId: Swift.String?
        public var comments: [GitHub.PullRequestReviewComment]?

        public init(event: Swift.String? = nil, nodeId: Swift.String? = nil, comments: [GitHub.PullRequestReviewComment]? = nil) {
            self.event = event
            self.nodeId = nodeId
            self.comments = comments
        }
    }
}
