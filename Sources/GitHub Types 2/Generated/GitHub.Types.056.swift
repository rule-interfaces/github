public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMembership: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var role: GitHub.TeamMembership.Role
        public var state: GitHub.TeamMembership.State

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, role: GitHub.TeamMembership.Role, state: GitHub.TeamMembership.State) {
            self.url = url
            self.role = role
            self.state = state
        }
    }
}

extension GitHub.TeamMembership.Role {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "member": .member
            case "maintainer": .maintainer
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .member: "member"
        case .maintainer: "maintainer"
        case .other(let value): value
        }
    }
}

extension GitHub.TeamMembership.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension GitHub.TeamMembership {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case maintainer
        case other(Swift.String)
    }
}

extension GitHub.TeamMembership {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case other(Swift.String)
    }
}
