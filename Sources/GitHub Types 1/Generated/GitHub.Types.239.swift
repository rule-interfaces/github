public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueEventDismissedReview: Hashable, Sendable, JSON.Coded {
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
