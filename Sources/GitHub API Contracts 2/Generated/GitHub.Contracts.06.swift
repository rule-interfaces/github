public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts2.Orgs.Codespaces.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SelectedUsers: SelectedUsers.Interface, Sendable {
        public protocol Interface {
            func create(org: Swift.String, _ request: GitHubContracts2.Orgs.Codespaces.Access.SelectedUsers.Request.Create) async throws(GitHub.Failure)
            func delete(org: Swift.String, _ request: GitHubContracts2.Orgs.Codespaces.Access.SelectedUsers.Request.Delete) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts2.Orgs.Codespaces.Access.SelectedUsers: HTTP.Interface {}

extension GitHubContracts2.Orgs.Codespaces.Access.SelectedUsers.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "codespaces/access/selected_users"
        HTTP.Body.json(GitHubContracts2.Orgs.Codespaces.Access.SelectedUsers.Request.Create.self)
    }
}

extension GitHubContracts2.Orgs.Codespaces.Access.SelectedUsers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "codespaces/access/selected_users"
        HTTP.Body.json(GitHubContracts2.Orgs.Codespaces.Access.SelectedUsers.Request.Delete.self)
    }
}

extension GitHubContracts2.Orgs.Codespaces.Access.SelectedUsers {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Codespaces.Access.SelectedUsers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var selectedUsernames: [Swift.String]

        public init(selectedUsernames: [Swift.String]) {
            self.selectedUsernames = selectedUsernames
        }
    }
}

extension GitHubContracts2.Orgs.Codespaces.Access.SelectedUsers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var selectedUsernames: [Swift.String]

        public init(selectedUsernames: [Swift.String]) {
            self.selectedUsernames = selectedUsernames
        }
    }
}
