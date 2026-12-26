public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestEvent: Hashable, Sendable, JSON.Coded {
        public var action: Swift.String
        public var number: Int64
        public var pullRequest: GitHub.PullRequestMinimal
        public var assignee: GitHub.SimpleUser?
        public var assignees: [GitHub.SimpleUser]?
        public var label: GitHub.Label?
        public var labels: [GitHub.Label]?

        public init(
            action: Swift.String,
            number: Int64,
            pullRequest: GitHub.PullRequestMinimal,
            assignee: GitHub.SimpleUser? = nil,
            assignees: [GitHub.SimpleUser]? = nil,
            label: GitHub.Label? = nil,
            labels: [GitHub.Label]? = nil
        ) {
            self.action = action
            self.number = number
            self.pullRequest = pullRequest
            self.assignee = assignee
            self.assignees = assignees
            self.label = label
            self.labels = labels
        }
    }
}
