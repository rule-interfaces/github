public import Coder
public import GitHub
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestStackMinimal: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var number: Int64
        public var nodeId: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var base: GitHub.PullRequestStackMinimal.Base
        public var open: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var pullRequests: [GitHub.PullRequestStackMinimal.PullRequests]

        public init(
            id: Int64,
            number: Int64,
            nodeId: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            base: GitHub.PullRequestStackMinimal.Base,
            open: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            pullRequests: [GitHub.PullRequestStackMinimal.PullRequests]
        ) {
            self.id = id
            self.number = number
            self.nodeId = nodeId
            self.url = url
            self.base = base
            self.open = open
            self.createdAt = createdAt
            self.pullRequests = pullRequests
        }
    }
}

extension GitHub.PullRequestStackMinimal.PullRequests.State {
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

extension GitHub.PullRequestStackMinimal.PullRequests {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case other(Swift.String)
    }
}

extension GitHub.PullRequestStackMinimal.PullRequests {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Head: Hashable, Sendable, JSON.Coded {
        public var ref: Swift.String
        public var sha: Swift.String

        public init(ref: Swift.String, sha: Swift.String) {
            self.ref = ref
            self.sha = sha
        }
    }
}

extension GitHub.PullRequestStackMinimal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var ref: Swift.String

        public init(ref: Swift.String) {
            self.ref = ref
        }
    }
}

extension GitHub.PullRequestStackMinimal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequests: Hashable, Sendable, JSON.Coded {
        public var number: Int64
        public var state: GitHub.PullRequestStackMinimal.PullRequests.State
        public var draft: Bool
        public var head: GitHub.PullRequestStackMinimal.PullRequests.Head
        public var mergedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            number: Int64,
            state: GitHub.PullRequestStackMinimal.PullRequests.State,
            draft: Bool,
            head: GitHub.PullRequestStackMinimal.PullRequests.Head,
            mergedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.number = number
            self.state = state
            self.draft = draft
            self.head = head
            self.mergedAt = mergedAt
        }
    }
}
