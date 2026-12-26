public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts2.Orgs.Codespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Access: Access.Interface, Sendable {
        public protocol Interface {
            var selectedUsers: GitHubContracts2.Orgs.Codespaces.Access.SelectedUsers { get }
            func replace(org: Swift.String, _ request: GitHubContracts2.Orgs.Codespaces.Access.Request.Replace) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts2.Orgs.Codespaces.Access: HTTP.Interface {}

extension GitHubContracts2.Orgs.Codespaces.Access.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "codespaces/access"
        HTTP.Body.json(GitHubContracts2.Orgs.Codespaces.Access.Request.Replace.self)
    }
}

extension GitHubContracts2.Orgs.Codespaces.Access {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Codespaces.Access.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var visibility: GitHubContracts2.Orgs.Codespaces.Access.Request.Replace.Visibility
        public var selectedUsernames: [Swift.String]?

        public init(visibility: GitHubContracts2.Orgs.Codespaces.Access.Request.Replace.Visibility, selectedUsernames: [Swift.String]? = nil) {
            self.visibility = visibility
            self.selectedUsernames = selectedUsernames
        }
    }
}

extension GitHubContracts2.Orgs.Codespaces.Access.Request.Replace.Visibility {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "selected_members": .selectedMembers
            case "all_members": .allMembers
            case "all_members_and_outside_collaborators": .allMembersAndOutsideCollaborators
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .disabled: "disabled"
        case .selectedMembers: "selected_members"
        case .allMembers: "all_members"
        case .allMembersAndOutsideCollaborators: "all_members_and_outside_collaborators"
        case .other(let value): value
        }
    }
}

extension GitHubContracts2.Orgs.Codespaces.Access.Request.Replace {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case selectedMembers
        case allMembers
        case allMembersAndOutsideCollaborators
        case other(Swift.String)
    }
}
