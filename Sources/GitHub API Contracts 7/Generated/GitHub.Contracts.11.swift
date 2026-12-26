public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts7.Repos.Pulls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Merge: Merge.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String, pullNumber: Int64) async throws(GitHub.Failure)
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64,
                _ request: GitHubContracts7.Repos.Pulls.Merge.Request.Replace
            ) async throws(GitHub.Failure) -> GitHub.PullRequestMergeResult
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Merge: HTTP.Interface {}

extension GitHubContracts7.Repos.Pulls.Merge.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/pulls/comments/{}")
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "merge"
    }
}

extension GitHubContracts7.Repos.Pulls.Merge.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "merge"
        HTTP.Body.json(GitHubContracts7.Repos.Pulls.Merge.Request.Replace.self)
    }
}

extension GitHubContracts7.Repos.Pulls.Merge {
    public enum Request {}
}

extension GitHubContracts7.Repos.Pulls.Merge.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var commitTitle: Swift.String?
        public var commitMessage: Swift.String?
        public var sha: Swift.String?
        public var mergeMethod: GitHubContracts7.Repos.Pulls.Merge.Request.Replace.MergeMethod?

        public init(
            commitTitle: Swift.String? = nil,
            commitMessage: Swift.String? = nil,
            sha: Swift.String? = nil,
            mergeMethod: GitHubContracts7.Repos.Pulls.Merge.Request.Replace.MergeMethod? = nil
        ) {
            self.commitTitle = commitTitle
            self.commitMessage = commitMessage
            self.sha = sha
            self.mergeMethod = mergeMethod
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Merge.Request.Replace.MergeMethod {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "merge": .merge
            case "squash": .squash
            case "rebase": .rebase
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .merge: "merge"
        case .squash: "squash"
        case .rebase: "rebase"
        case .other(let value): value
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Merge.Request.Replace {
    public enum MergeMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merge
        case squash
        case rebase
        case other(Swift.String)
    }
}
