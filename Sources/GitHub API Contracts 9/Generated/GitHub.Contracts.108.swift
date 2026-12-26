public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts9.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Memberships: Memberships.Interface, Sendable {
        public protocol Interface {
            func get(teamId: Int64, username: Swift.String) async throws(GitHub.Failure) -> GitHub.TeamMembership
            func replace(teamId: Int64, username: Swift.String, _ request: GitHubContracts9.Teams.Memberships.Request.Replace) async throws(GitHub.Failure) -> GitHub.TeamMembership
            func delete(teamId: Int64, username: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts9.Teams.Memberships: HTTP.Interface {}

extension GitHubContracts9.Teams.Memberships.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "teams"
        \.teamId
        "memberships"
        \.username
    }
}

extension GitHubContracts9.Teams.Memberships.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "teams"
        \.teamId
        "memberships"
        \.username
        HTTP.Body.json(GitHubContracts9.Teams.Memberships.Request.Replace.self)
    }
}

extension GitHubContracts9.Teams.Memberships.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "teams"
        \.teamId
        "memberships"
        \.username
    }
}

extension GitHubContracts9.Teams.Memberships {
    public enum Request {}
}

extension GitHubContracts9.Teams.Memberships.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var role: GitHubContracts9.Teams.Memberships.Request.Replace.Role?

        public init(role: GitHubContracts9.Teams.Memberships.Request.Replace.Role? = nil) {
            self.role = role
        }
    }
}

extension GitHubContracts9.Teams.Memberships.Request.Replace.Role {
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

extension GitHubContracts9.Teams.Memberships.Request.Replace {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case maintainer
        case other(Swift.String)
    }
}
