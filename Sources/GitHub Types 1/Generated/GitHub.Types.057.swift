public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InteractionLimitResponse: Hashable, Sendable, JSON.Coded {
        public var limit: GitHub.InteractionLimitResponse.Limit
        public var origin: Swift.String
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(limit: GitHub.InteractionLimitResponse.Limit, origin: Swift.String, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.limit = limit
            self.origin = origin
            self.expiresAt = expiresAt
        }
    }
}

extension GitHub.InteractionLimitResponse.Limit {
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

extension GitHub.InteractionLimitResponse {
    public enum Limit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case existingUsers
        case contributorsOnly
        case collaboratorsOnly
        case other(Swift.String)
    }
}
