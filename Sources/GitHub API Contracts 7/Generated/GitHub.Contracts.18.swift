public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts7.Repos.Pulls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UpdateBranch: UpdateBranch.Interface, Sendable {
        public protocol Interface {
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64,
                _ request: GitHubContracts7.Repos.Pulls.UpdateBranch.Request.Replace
            ) async throws(GitHub.Failure) -> GitHubContracts7.Repos.Pulls.UpdateBranch.Reply.Replace
        }
    }
}

extension GitHubContracts7.Repos.Pulls.UpdateBranch: HTTP.Interface {}

extension GitHubContracts7.Repos.Pulls.UpdateBranch.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "update-branch"
        HTTP.Body.json(GitHubContracts7.Repos.Pulls.UpdateBranch.Request.Replace.self)
    }
}

extension GitHubContracts7.Repos.Pulls.UpdateBranch {
    public enum Request {}
}

extension GitHubContracts7.Repos.Pulls.UpdateBranch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var expectedHeadSha: Swift.String?

        public init(expectedHeadSha: Swift.String? = nil) {
            self.expectedHeadSha = expectedHeadSha
        }
    }
}

extension GitHubContracts7.Repos.Pulls.UpdateBranch {
    public enum Reply {}
}

extension GitHubContracts7.Repos.Pulls.UpdateBranch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var message: Swift.String?
        public var url: Swift.String?

        public init(message: Swift.String? = nil, url: Swift.String? = nil) {
            self.message = message
            self.url = url
        }
    }
}
