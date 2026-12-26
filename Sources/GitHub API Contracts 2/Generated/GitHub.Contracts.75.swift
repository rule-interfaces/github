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

extension GitHubContracts2.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Memberships: Memberships.Interface, Sendable {
        public protocol Interface {
            func get(org: Swift.String, username: Swift.String) async throws(GitHub.Failure) -> GitHub.OrgMembership
            func replace(org: Swift.String, username: Swift.String, _ request: GitHubContracts2.Orgs.Memberships.Request.Replace) async throws(GitHub.Failure) -> GitHub.OrgMembership
            func delete(org: Swift.String, username: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts2.Orgs.Memberships: HTTP.Interface {}

extension GitHubContracts2.Orgs.Memberships.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "memberships"
        \.username
    }
}

extension GitHubContracts2.Orgs.Memberships.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "memberships"
        \.username
        HTTP.Body.json(GitHubContracts2.Orgs.Memberships.Request.Replace.self)
    }
}

extension GitHubContracts2.Orgs.Memberships.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "memberships"
        \.username
    }
}

extension GitHubContracts2.Orgs.Memberships {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Memberships.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var role: GitHubContracts2.Orgs.Memberships.Request.Replace.Role?

        public init(role: GitHubContracts2.Orgs.Memberships.Request.Replace.Role? = nil) {
            self.role = role
        }
    }
}

extension GitHubContracts2.Orgs.Memberships.Request.Replace.Role {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "member": .member
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .admin: "admin"
        case .member: "member"
        case .other(let value): value
        }
    }
}

extension GitHubContracts2.Orgs.Memberships.Request.Replace {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case member
        case other(Swift.String)
    }
}
