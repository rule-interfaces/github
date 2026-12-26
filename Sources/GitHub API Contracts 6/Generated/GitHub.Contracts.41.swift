public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts6.Repos.Issues.SubIssues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Priority: Priority.Interface, Sendable {
        public protocol Interface {
            func update(
                owner: Swift.String,
                repo: Swift.String,
                issueNumber: Int64,
                _ request: GitHubContracts6.Repos.Issues.SubIssues.Priority.Request.Update
            ) async throws(GitHub.Failure) -> GitHub.Issue
        }
    }
}

extension GitHubContracts6.Repos.Issues.SubIssues.Priority: HTTP.Interface {}

extension GitHubContracts6.Repos.Issues.SubIssues.Priority.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "sub_issues/priority"
        HTTP.Body.json(GitHubContracts6.Repos.Issues.SubIssues.Priority.Request.Update.self)
    }
}

extension GitHubContracts6.Repos.Issues.SubIssues.Priority {
    public enum Request {}
}

extension GitHubContracts6.Repos.Issues.SubIssues.Priority.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var subIssueId: Int64
        public var afterId: Int64?
        public var beforeId: Int64?

        public init(subIssueId: Int64, afterId: Int64? = nil, beforeId: Int64? = nil) {
            self.subIssueId = subIssueId
            self.afterId = afterId
            self.beforeId = beforeId
        }
    }
}
