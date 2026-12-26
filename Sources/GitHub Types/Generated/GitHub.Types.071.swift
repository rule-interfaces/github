public import Coder
public import GitHub
public import GitHub_Types_2
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestsOnAlerts: Hashable, Sendable, JSON.Coded {
        public var number: Int64
        public var id: Int64
        public var repository: GitHub.SimpleRepository
        public var title: Swift.String
        public var state: GitHub.PullRequestsOnAlerts.State
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var draft: Bool
        public var mergedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            number: Int64,
            id: Int64,
            repository: GitHub.SimpleRepository,
            title: Swift.String,
            state: GitHub.PullRequestsOnAlerts.State,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            draft: Bool,
            mergedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.number = number
            self.id = id
            self.repository = repository
            self.title = title
            self.state = state
            self.htmlUrl = htmlUrl
            self.url = url
            self.draft = draft
            self.mergedAt = mergedAt
        }
    }
}

extension GitHub.PullRequestsOnAlerts.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "open": .open
            case "closed": .closed
            case "merged": .merged
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .open: "open"
        case .closed: "closed"
        case .merged: "merged"
        case .other(let value): value
        }
    }
}

extension GitHub.PullRequestsOnAlerts {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case merged
        case other(Swift.String)
    }
}
