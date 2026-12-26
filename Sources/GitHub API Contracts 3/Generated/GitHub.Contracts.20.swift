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

extension GitHubContracts3.Orgs.Properties {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Installations: Installations.Interface, Sendable {
        public protocol Interface {
            var schema: GitHubContracts3.Orgs.Properties.Installations.Schema { get }
            var values: GitHubContracts3.Orgs.Properties.Installations.Values { get }
            func list(org: Swift.String) async throws(GitHub.Failure) -> [GitHub.OrganizationExternalPropertyInstallation]
            func create(org: Swift.String, _ request: GitHubContracts3.Orgs.Properties.Installations.Request.Create) async throws(GitHub.Failure) -> GitHub.OrganizationExternalPropertyInstallation
        }
    }
}

extension GitHubContracts3.Orgs.Properties.Installations: HTTP.Interface {}

extension GitHubContracts3.Orgs.Properties.Installations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "properties/installations"
    }
}

extension GitHubContracts3.Orgs.Properties.Installations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "properties/installations"
        HTTP.Body.json(GitHubContracts3.Orgs.Properties.Installations.Request.Create.self)
    }
}

extension GitHubContracts3.Orgs.Properties.Installations {
    public enum Request {}
}

extension GitHubContracts3.Orgs.Properties.Installations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var displayName: Swift.String
        public var installationId: Int64?

        public init(displayName: Swift.String, installationId: Int64? = nil) {
            self.displayName = displayName
            self.installationId = installationId
        }
    }
}
