public import GitHub
public import GitHub_Types_2
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimelineCommitCommentedEvent: Hashable, Sendable, JSON.Coded {
        public var event: Swift.String?
        public var nodeId: Swift.String?
        public var commitId: Swift.String?
        public var comments: [GitHub.CommitComment]?

        public init(event: Swift.String? = nil, nodeId: Swift.String? = nil, commitId: Swift.String? = nil, comments: [GitHub.CommitComment]? = nil) {
            self.event = event
            self.nodeId = nodeId
            self.commitId = commitId
            self.comments = comments
        }
    }
}
