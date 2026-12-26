public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts7.Repos.Pulls.Reviews {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dismissals: Dismissals.Interface, Sendable {
        public protocol Interface {
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64,
                reviewId: Int64,
                _ request: GitHubContracts7.Repos.Pulls.Reviews.Dismissals.Request.Replace
            ) async throws(GitHub.Failure) -> GitHub.PullRequestReview
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Reviews.Dismissals: HTTP.Interface {}

extension GitHubContracts7.Repos.Pulls.Reviews.Dismissals.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "reviews"
        \.reviewId
        "dismissals"
        HTTP.Body.json(GitHubContracts7.Repos.Pulls.Reviews.Dismissals.Request.Replace.self)
    }
}

extension GitHubContracts7.Repos.Pulls.Reviews.Dismissals {
    public enum Request {}
}

extension GitHubContracts7.Repos.Pulls.Reviews.Dismissals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var message: Swift.String
        public var event: Swift.String?

        public init(message: Swift.String, event: Swift.String? = nil) {
            self.message = message
            self.event = event
        }
    }
}
