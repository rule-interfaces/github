public import Coder
public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CopilotSeatDetails: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var assignee: GitHub.NullableSimpleUser?
        public var organization: GitHub.NullableOrganizationSimple?
        public var assigningTeam: GitHub.CopilotSeatDetails.AssigningTeam?
        public var pendingCancellationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var lastActivityAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastActivityEditor: Swift.String?
        public var lastAuthenticatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var planType: GitHub.CopilotSeatDetails.PlanType?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            assignee: GitHub.NullableSimpleUser? = nil,
            organization: GitHub.NullableOrganizationSimple? = nil,
            assigningTeam: GitHub.CopilotSeatDetails.AssigningTeam? = nil,
            pendingCancellationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            lastActivityAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastActivityEditor: Swift.String? = nil,
            lastAuthenticatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            planType: GitHub.CopilotSeatDetails.PlanType? = nil
        ) {
            self.createdAt = createdAt
            self.assignee = assignee
            self.organization = organization
            self.assigningTeam = assigningTeam
            self.pendingCancellationDate = pendingCancellationDate
            self.lastActivityAt = lastActivityAt
            self.lastActivityEditor = lastActivityEditor
            self.lastAuthenticatedAt = lastAuthenticatedAt
            self.updatedAt = updatedAt
            self.planType = planType
        }
    }
}

extension GitHub.CopilotSeatDetails.AssigningTeam {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "members_url", "name", "permission", "html_url", "repositories_url", "slug", "type"]) {
                    return .team(try GitHub.Team.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["id", "url", "members_url", "name", "html_url", "slug", "created_at", "updated_at"]) {
                    return .enterpriseTeam(try GitHub.EnterpriseTeam.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .team(let value): try GitHub.Team.coder.json(value)
                case .enterpriseTeam(let value): try GitHub.EnterpriseTeam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.CopilotSeatDetails.PlanType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "business": .business
            case "enterprise": .enterprise
            case "unknown": .unknown
            case "access": .access
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .business: "business"
        case .enterprise: "enterprise"
        case .unknown: "unknown"
        case .access: "access"
        case .other(let value): value
        }
    }
}

extension GitHub.CopilotSeatDetails {
    public enum AssigningTeam: Hashable, Sendable, JSON.Coded {
        indirect case team(GitHub.Team)
        indirect case enterpriseTeam(GitHub.EnterpriseTeam)
        case other(JSON)
    }
}

extension GitHub.CopilotSeatDetails {
    public enum PlanType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case enterprise
        case unknown
        case access
        case other(Swift.String)
    }
}
