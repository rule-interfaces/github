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

extension GitHubContracts1.Orgs.Actions.Oidc.Customization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sub: Sub.Interface, Sendable {
        public protocol Interface {
            func get(org: Swift.String) async throws(GitHub.Failure) -> GitHub.OidcCustomSub
            func replace(org: Swift.String, _ request: GitHubContracts1.Orgs.Actions.Oidc.Customization.Sub.Request.Replace) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Oidc.Customization.Sub: HTTP.Interface {}

extension GitHubContracts1.Orgs.Actions.Oidc.Customization.Sub.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/oidc/customization/sub"
    }
}

extension GitHubContracts1.Orgs.Actions.Oidc.Customization.Sub.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "actions/oidc/customization/sub"
        HTTP.Body.json(GitHubContracts1.Orgs.Actions.Oidc.Customization.Sub.Request.Replace.self)
    }
}

extension GitHubContracts1.Orgs.Actions.Oidc.Customization.Sub {
    public enum Request {}
}

extension GitHubContracts1.Orgs.Actions.Oidc.Customization.Sub.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var includeClaimKeys: [Swift.String]?
        public var useImmutableSubject: Bool?

        public init(includeClaimKeys: [Swift.String]? = nil, useImmutableSubject: Bool? = nil) {
            self.includeClaimKeys = includeClaimKeys
            self.useImmutableSubject = useImmutableSubject
        }
    }
}
