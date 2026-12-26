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

extension GitHubContracts4.Repos.Actions.Oidc.Customization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sub: Sub.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.OidcCustomSubRepo
            func replace(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts4.Repos.Actions.Oidc.Customization.Sub.Request.Replace) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Actions.Oidc.Customization.Sub: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Oidc.Customization.Sub.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/oidc/customization/sub"
    }
}

extension GitHubContracts4.Repos.Actions.Oidc.Customization.Sub.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "actions/oidc/customization/sub"
        HTTP.Body.json(GitHubContracts4.Repos.Actions.Oidc.Customization.Sub.Request.Replace.self)
    }
}

extension GitHubContracts4.Repos.Actions.Oidc.Customization.Sub {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Oidc.Customization.Sub.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var useDefault: Bool
        public var includeClaimKeys: [Swift.String]?
        public var useImmutableSubject: Bool?

        public init(useDefault: Bool, includeClaimKeys: [Swift.String]? = nil, useImmutableSubject: Bool? = nil) {
            self.useDefault = useDefault
            self.includeClaimKeys = includeClaimKeys
            self.useImmutableSubject = useImmutableSubject
        }
    }
}
