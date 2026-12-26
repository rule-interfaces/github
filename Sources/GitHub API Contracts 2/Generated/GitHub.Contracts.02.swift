public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts2.Orgs.CodeSecurity.Configurations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Detach: Detach.Interface, Sendable {
        public protocol Interface {
            func delete(org: Swift.String, _ request: GitHubContracts2.Orgs.CodeSecurity.Configurations.Detach.Request.Delete) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts2.Orgs.CodeSecurity.Configurations.Detach: HTTP.Interface {}

extension GitHubContracts2.Orgs.CodeSecurity.Configurations.Detach.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "code-security/configurations/detach"
        HTTP.Body.json(GitHubContracts2.Orgs.CodeSecurity.Configurations.Detach.Request.Delete.self)
    }
}

extension GitHubContracts2.Orgs.CodeSecurity.Configurations.Detach {
    public enum Request {}
}

extension GitHubContracts2.Orgs.CodeSecurity.Configurations.Detach.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var selectedRepositoryIds: [Int64]

        public init(selectedRepositoryIds: [Int64]) {
            self.selectedRepositoryIds = selectedRepositoryIds
        }
    }
}
