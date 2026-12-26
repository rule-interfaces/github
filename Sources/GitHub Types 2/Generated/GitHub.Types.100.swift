public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestStackPullRequest: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var number: Int64
        public var url: Swift.String
        public var head: GitHub.PullRequestStackPullRequest.Head
        public var base: GitHub.PullRequestStackPullRequest.Base
        public var nodeId: Swift.String
        public var title: Swift.String
        public var state: GitHub.PullRequestStackPullRequest.State
        public var draft: Bool
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var mergedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var user: GitHub.NullableSimpleUser?

        public init(
            id: Int64,
            number: Int64,
            url: Swift.String,
            head: GitHub.PullRequestStackPullRequest.Head,
            base: GitHub.PullRequestStackPullRequest.Base,
            nodeId: Swift.String,
            title: Swift.String,
            state: GitHub.PullRequestStackPullRequest.State,
            draft: Bool,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            mergedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            user: GitHub.NullableSimpleUser? = nil
        ) {
            self.id = id
            self.number = number
            self.url = url
            self.head = head
            self.base = base
            self.nodeId = nodeId
            self.title = title
            self.state = state
            self.draft = draft
            self.htmlUrl = htmlUrl
            self.mergedAt = mergedAt
            self.user = user
        }
    }
}

extension GitHub.PullRequestStackPullRequest.Head {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repo: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var url: Swift.String
        public var name: Swift.String

        public init(id: Int64, url: Swift.String, name: Swift.String) {
            self.id = id
            self.url = url
            self.name = name
        }
    }
}

extension GitHub.PullRequestStackPullRequest.Base {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repo: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var url: Swift.String
        public var name: Swift.String

        public init(id: Int64, url: Swift.String, name: Swift.String) {
            self.id = id
            self.url = url
            self.name = name
        }
    }
}

extension GitHub.PullRequestStackPullRequest.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "open": .open
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .open: "open"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension GitHub.PullRequestStackPullRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Head: Hashable, Sendable, JSON.Coded {
        public var ref: Swift.String
        public var sha: Swift.String
        public var repo: GitHub.PullRequestStackPullRequest.Head.Repo

        public init(ref: Swift.String, sha: Swift.String, repo: GitHub.PullRequestStackPullRequest.Head.Repo) {
            self.ref = ref
            self.sha = sha
            self.repo = repo
        }
    }
}

extension GitHub.PullRequestStackPullRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var ref: Swift.String
        public var sha: Swift.String
        public var repo: GitHub.PullRequestStackPullRequest.Base.Repo

        public init(ref: Swift.String, sha: Swift.String, repo: GitHub.PullRequestStackPullRequest.Base.Repo) {
            self.ref = ref
            self.sha = sha
            self.repo = repo
        }
    }
}

extension GitHub.PullRequestStackPullRequest {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case other(Swift.String)
    }
}
