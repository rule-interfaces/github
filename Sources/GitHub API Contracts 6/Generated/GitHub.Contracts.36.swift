public import GitHub
public import GitHub_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts6.Repos.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lock: Lock.Interface, Sendable {
        public protocol Interface {
            func replace(owner: Swift.String, repo: Swift.String, issueNumber: Int64, _ request: GitHubContracts6.Repos.Issues.Lock.Request.Replace) async throws(GitHub.Failure)
            func delete(owner: Swift.String, repo: Swift.String, issueNumber: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts6.Repos.Issues.Lock: HTTP.Interface {}

extension GitHubContracts6.Repos.Issues.Lock.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "lock"
        HTTP.Body.json(GitHubContracts6.Repos.Issues.Lock.Request.Replace.self)
    }
}

extension GitHubContracts6.Repos.Issues.Lock.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("repos/{}/{}/issues/comments/{}")
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "lock"
    }
}

extension GitHubContracts6.Repos.Issues.Lock {
    public enum Request {}
}

extension GitHubContracts6.Repos.Issues.Lock.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var lockReason: GitHubContracts6.Repos.Issues.Lock.Request.Replace.LockReason?

        public init(lockReason: GitHubContracts6.Repos.Issues.Lock.Request.Replace.LockReason? = nil) {
            self.lockReason = lockReason
        }
    }
}

extension GitHubContracts6.Repos.Issues.Lock.Request.Replace.LockReason {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "off-topic": .offTopic
            case "too heated": .tooHeated
            case "resolved": .resolved
            case "spam": .spam
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .offTopic: "off-topic"
        case .tooHeated: "too heated"
        case .resolved: "resolved"
        case .spam: "spam"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Lock.Request.Replace {
    public enum LockReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case offTopic
        case tooHeated
        case resolved
        case spam
        case other(Swift.String)
    }
}
