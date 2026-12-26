public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuesEvent: Hashable, Sendable, JSON.Coded {
        public var action: Swift.String
        public var issue: GitHub.Issue
        public var assignee: GitHub.SimpleUser?
        public var assignees: [GitHub.SimpleUser]?
        public var label: GitHub.Label?
        public var labels: [GitHub.Label]?

        public init(action: Swift.String, issue: GitHub.Issue, assignee: GitHub.SimpleUser? = nil, assignees: [GitHub.SimpleUser]? = nil, label: GitHub.Label? = nil, labels: [GitHub.Label]? = nil) {
            self.action = action
            self.issue = issue
            self.assignee = assignee
            self.assignees = assignees
            self.label = label
            self.labels = labels
        }
    }
}
