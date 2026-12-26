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

extension GitHubContracts9.Enterprises.Actions.Oidc.Customization.Properties {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repo: Repo.Interface, Sendable {
        public protocol Interface {
            func list(enterprise: Swift.String) async throws(GitHub.Failure) -> [GitHub.OidcCustomPropertyInclusion]
            func create(
                enterprise: Swift.String,
                _ request: GitHubContracts9.Enterprises.Actions.Oidc.Customization.Properties.Repo.Request.Create
            ) async throws(GitHub.Failure) -> GitHub.OidcCustomPropertyInclusion
            func delete(enterprise: Swift.String, customPropertyName: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts9.Enterprises.Actions.Oidc.Customization.Properties.Repo: HTTP.Interface {}

extension GitHubContracts9.Enterprises.Actions.Oidc.Customization.Properties.Repo.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "enterprises"
        \.enterprise
        "actions/oidc/customization/properties/repo"
    }
}

extension GitHubContracts9.Enterprises.Actions.Oidc.Customization.Properties.Repo.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "enterprises"
        \.enterprise
        "actions/oidc/customization/properties/repo"
        HTTP.Body.json(GitHubContracts9.Enterprises.Actions.Oidc.Customization.Properties.Repo.Request.Create.self)
    }
}

extension GitHubContracts9.Enterprises.Actions.Oidc.Customization.Properties.Repo.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "enterprises"
        \.enterprise
        "actions/oidc/customization/properties/repo"
        \.customPropertyName
    }
}

extension GitHubContracts9.Enterprises.Actions.Oidc.Customization.Properties.Repo {
    public enum Request {}
}

extension GitHubContracts9.Enterprises.Actions.Oidc.Customization.Properties.Repo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var customPropertyName: Swift.String

        public init(customPropertyName: Swift.String) {
            self.customPropertyName = customPropertyName
        }
    }
}
