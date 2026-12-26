public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueCommentEvent: Hashable, Sendable, JSON.Coded {
        public var action: Swift.String
        public var issue: GitHub.Issue
        public var comment: GitHub.IssueComment

        public init(action: Swift.String, issue: GitHub.Issue, comment: GitHub.IssueComment) {
            self.action = action
            self.issue = issue
            self.comment = comment
        }
    }
}
