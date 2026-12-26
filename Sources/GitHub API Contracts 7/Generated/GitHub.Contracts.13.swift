public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts7.Repos.Pulls.RequestedReviewers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rerequest: Rerequest.Interface, Sendable {
        public protocol Interface {
            func create(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64,
                _ request: GitHubContracts7.Repos.Pulls.RequestedReviewers.Rerequest.Request.Create
            ) async throws(GitHub.Failure) -> GitHub.PullRequestSimple
        }
    }
}

extension GitHubContracts7.Repos.Pulls.RequestedReviewers.Rerequest: HTTP.Interface {}

extension GitHubContracts7.Repos.Pulls.RequestedReviewers.Rerequest.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "requested_reviewers/rerequest"
        HTTP.Body.json(GitHubContracts7.Repos.Pulls.RequestedReviewers.Rerequest.Request.Create.self)
    }
}

extension GitHubContracts7.Repos.Pulls.RequestedReviewers.Rerequest {
    public enum Request {}
}

extension GitHubContracts7.Repos.Pulls.RequestedReviewers.Rerequest.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var reviewers: [Swift.String]?
        public var teamReviewers: [Swift.String]?

        public init(reviewers: [Swift.String]? = nil, teamReviewers: [Swift.String]? = nil) {
            self.reviewers = reviewers
            self.teamReviewers = teamReviewers
        }
    }
}
