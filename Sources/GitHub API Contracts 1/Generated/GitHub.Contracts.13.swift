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

extension GitHubContracts1.Orgs.Actions.Oidc.Customization.Properties {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repo: Repo.Interface, Sendable {
        public protocol Interface {
            func list(org: Swift.String) async throws(GitHub.Failure) -> [GitHub.OidcCustomPropertyInclusion]
            func create(
                org: Swift.String,
                _ request: GitHubContracts1.Orgs.Actions.Oidc.Customization.Properties.Repo.Request.Create
            ) async throws(GitHub.Failure) -> GitHub.OidcCustomPropertyInclusion
            func delete(org: Swift.String, customPropertyName: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Oidc.Customization.Properties.Repo: HTTP.Interface {}

extension GitHubContracts1.Orgs.Actions.Oidc.Customization.Properties.Repo.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/oidc/customization/properties/repo"
    }
}

extension GitHubContracts1.Orgs.Actions.Oidc.Customization.Properties.Repo.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "actions/oidc/customization/properties/repo"
        HTTP.Body.json(GitHubContracts1.Orgs.Actions.Oidc.Customization.Properties.Repo.Request.Create.self)
    }
}

extension GitHubContracts1.Orgs.Actions.Oidc.Customization.Properties.Repo.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "actions/oidc/customization/properties/repo"
        \.customPropertyName
    }
}

extension GitHubContracts1.Orgs.Actions.Oidc.Customization.Properties.Repo {
    public enum Request {}
}

extension GitHubContracts1.Orgs.Actions.Oidc.Customization.Properties.Repo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var customPropertyName: Swift.String

        public init(customPropertyName: Swift.String) {
            self.customPropertyName = customPropertyName
        }
    }
}
