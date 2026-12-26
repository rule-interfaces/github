public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts7.Repos.Pulls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MergeAsync: MergeAsync.Interface, Sendable {
        public protocol Interface {
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64,
                _ request: GitHubContracts7.Repos.Pulls.MergeAsync.Request.Replace
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.PullRequestMergeAsyncResult>
            func get(owner: Swift.String, repo: Swift.String, pullNumber: Int64, uuid: Swift.String) async throws(GitHub.Failure) -> GitHub.PullRequestMergeAsyncResult
        }
    }
}

extension GitHubContracts7.Repos.Pulls.MergeAsync: HTTP.Interface {}

extension GitHubContracts7.Repos.Pulls.MergeAsync.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "merge-async"
        HTTP.Body.json(GitHubContracts7.Repos.Pulls.MergeAsync.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<GitHub.PullRequestMergeAsyncResult.Codec>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(GitHub.PullRequestMergeAsyncResult.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts7.Repos.Pulls.MergeAsync.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/pulls/comments/{}/reactions")
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "merge-async"
        \.uuid
    }
}

extension GitHubContracts7.Repos.Pulls.MergeAsync {
    public enum Request {}
}

extension GitHubContracts7.Repos.Pulls.MergeAsync.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var commitTitle: Swift.String?
        public var commitMessage: Swift.String?
        public var sha: Swift.String?
        public var mergeMethod: GitHubContracts7.Repos.Pulls.MergeAsync.Request.Replace.MergeMethod?
        public var mergeAction: GitHubContracts7.Repos.Pulls.MergeAsync.Request.Replace.MergeAction?
        public var bypassRules: Bool?

        public init(
            commitTitle: Swift.String? = nil,
            commitMessage: Swift.String? = nil,
            sha: Swift.String? = nil,
            mergeMethod: GitHubContracts7.Repos.Pulls.MergeAsync.Request.Replace.MergeMethod? = nil,
            mergeAction: GitHubContracts7.Repos.Pulls.MergeAsync.Request.Replace.MergeAction? = nil,
            bypassRules: Bool? = nil
        ) {
            self.commitTitle = commitTitle
            self.commitMessage = commitMessage
            self.sha = sha
            self.mergeMethod = mergeMethod
            self.mergeAction = mergeAction
            self.bypassRules = bypassRules
        }
    }
}

extension GitHubContracts7.Repos.Pulls.MergeAsync.Request.Replace.MergeMethod {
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

extension GitHubContracts7.Repos.Pulls.MergeAsync.Request.Replace.MergeAction {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "direct_merge": .directMerge
            case "merge_queue": .mergeQueue
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .`default`: "default"
        case .directMerge: "direct_merge"
        case .mergeQueue: "merge_queue"
        case .other(let value): value
        }
    }
}

extension GitHubContracts7.Repos.Pulls.MergeAsync.Request.Replace {
    public enum MergeMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merge
        case squash
        case rebase
        case other(Swift.String)
    }
}

extension GitHubContracts7.Repos.Pulls.MergeAsync.Request.Replace {
    public enum MergeAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case directMerge
        case mergeQueue
        case other(Swift.String)
    }
}
