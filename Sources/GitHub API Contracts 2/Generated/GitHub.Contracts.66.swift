public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts2.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InteractionLimits: InteractionLimits.Interface, Sendable {
        public protocol Interface {
            var pulls: GitHubContracts2.Orgs.InteractionLimits.Pulls { get }
            func get(org: Swift.String) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.InteractionLimits.Reply.Get
            func replace(org: Swift.String, _ request: GitHubContracts2.Orgs.InteractionLimits.Request.Replace) async throws(GitHub.Failure) -> GitHub.InteractionLimitResponse
            func delete(org: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts2.Orgs.InteractionLimits: HTTP.Interface {}

extension GitHubContracts2.Orgs.InteractionLimits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "interaction-limits"
    }
}

extension GitHubContracts2.Orgs.InteractionLimits.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "interaction-limits"
        HTTP.Body.json(GitHubContracts2.Orgs.InteractionLimits.Request.Replace.self)
    }
}

extension GitHubContracts2.Orgs.InteractionLimits.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "interaction-limits"
    }
}

extension GitHubContracts2.Orgs.InteractionLimits {
    public enum Request {}
}

extension GitHubContracts2.Orgs.InteractionLimits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var limit: GitHubContracts2.Orgs.InteractionLimits.Request.Replace.Limit
        public var expiry: GitHubContracts2.Orgs.InteractionLimits.Request.Replace.Expiry?

        public init(limit: GitHubContracts2.Orgs.InteractionLimits.Request.Replace.Limit, expiry: GitHubContracts2.Orgs.InteractionLimits.Request.Replace.Expiry? = nil) {
            self.limit = limit
            self.expiry = expiry
        }
    }
}

extension GitHubContracts2.Orgs.InteractionLimits {
    public enum Reply {}
}

extension GitHubContracts2.Orgs.InteractionLimits.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case interactionLimitResponse(GitHub.InteractionLimitResponse)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension GitHubContracts2.Orgs.InteractionLimits.Reply.Get {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["limit", "origin", "expires_at"]) { return .interactionLimitResponse(try GitHub.InteractionLimitResponse.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .interactionLimitResponse(let value): try GitHub.InteractionLimitResponse.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts2.Orgs.InteractionLimits.Request.Replace.Limit {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "existing_users": .existingUsers
            case "contributors_only": .contributorsOnly
            case "collaborators_only": .collaboratorsOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .existingUsers: "existing_users"
        case .contributorsOnly: "contributors_only"
        case .collaboratorsOnly: "collaborators_only"
        case .other(let value): value
        }
    }
}

extension GitHubContracts2.Orgs.InteractionLimits.Request.Replace.Expiry {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "one_day": .oneDay
            case "three_days": .threeDays
            case "one_week": .oneWeek
            case "one_month": .oneMonth
            case "six_months": .sixMonths
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .oneDay: "one_day"
        case .threeDays: "three_days"
        case .oneWeek: "one_week"
        case .oneMonth: "one_month"
        case .sixMonths: "six_months"
        case .other(let value): value
        }
    }
}

extension GitHubContracts2.Orgs.InteractionLimits.Request.Replace {
    public enum Limit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case existingUsers
        case contributorsOnly
        case collaboratorsOnly
        case other(Swift.String)
    }
}

extension GitHubContracts2.Orgs.InteractionLimits.Request.Replace {
    public enum Expiry: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneDay
        case threeDays
        case oneWeek
        case oneMonth
        case sixMonths
        case other(Swift.String)
    }
}
