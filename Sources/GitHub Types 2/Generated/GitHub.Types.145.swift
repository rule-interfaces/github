public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryAdvisoryCredit: Hashable, Sendable, JSON.Coded {
        public var user: GitHub.SimpleUser
        public var type: GitHub.RepositoryAdvisoryCredit.TypeValue
        public var state: GitHub.RepositoryAdvisoryCredit.State

        public init(user: GitHub.SimpleUser, type: GitHub.RepositoryAdvisoryCredit.TypeValue, state: GitHub.RepositoryAdvisoryCredit.State) {
            self.user = user
            self.type = type
            self.state = state
        }
    }
}

extension GitHub.RepositoryAdvisoryCredit.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "analyst": .analyst
            case "finder": .finder
            case "reporter": .reporter
            case "coordinator": .coordinator
            case "remediation_developer": .remediationDeveloper
            case "remediation_reviewer": .remediationReviewer
            case "remediation_verifier": .remediationVerifier
            case "tool": .tool
            case "sponsor": .sponsor
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .analyst: "analyst"
        case .finder: "finder"
        case .reporter: "reporter"
        case .coordinator: "coordinator"
        case .remediationDeveloper: "remediation_developer"
        case .remediationReviewer: "remediation_reviewer"
        case .remediationVerifier: "remediation_verifier"
        case .tool: "tool"
        case .sponsor: "sponsor"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension GitHub.RepositoryAdvisoryCredit.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "accepted": .accepted
            case "declined": .declined
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .accepted: "accepted"
        case .declined: "declined"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryAdvisoryCredit {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case analyst
        case finder
        case reporter
        case coordinator
        case remediationDeveloper
        case remediationReviewer
        case remediationVerifier
        case tool
        case sponsor
        case other
        case otherValue(Swift.String)
    }
}

extension GitHub.RepositoryAdvisoryCredit {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case declined
        case pending
        case other(Swift.String)
    }
}
