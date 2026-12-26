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
    public struct CampaignSummary: Hashable, Sendable, JSON.Coded {
        public var number: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: Swift.String
        public var managers: [GitHub.SimpleUser]
        public var endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: GitHub.CampaignSummary.State
        public var name: Swift.String?
        public var teamManagers: [GitHub.Team]?
        public var publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var contactLink: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var alertStats: GitHub.CampaignSummary.AlertStats?

        public init(
            number: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: Swift.String,
            managers: [GitHub.SimpleUser],
            endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: GitHub.CampaignSummary.State,
            name: Swift.String? = nil,
            teamManagers: [GitHub.Team]? = nil,
            publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            contactLink: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            alertStats: GitHub.CampaignSummary.AlertStats? = nil
        ) {
            self.number = number
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.managers = managers
            self.endsAt = endsAt
            self.state = state
            self.name = name
            self.teamManagers = teamManagers
            self.publishedAt = publishedAt
            self.closedAt = closedAt
            self.contactLink = contactLink
            self.alertStats = alertStats
        }
    }
}

extension GitHub.CampaignSummary.State {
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

extension GitHub.CampaignSummary {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case other(Swift.String)
    }
}

extension GitHub.CampaignSummary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertStats: Hashable, Sendable, JSON.Coded {
        public var openCount: Int64
        public var closedCount: Int64
        public var inProgressCount: Int64

        public init(openCount: Int64, closedCount: Int64, inProgressCount: Int64) {
            self.openCount = openCount
            self.closedCount = closedCount
            self.inProgressCount = inProgressCount
        }
    }
}
