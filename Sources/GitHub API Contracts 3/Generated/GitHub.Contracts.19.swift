public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts3.Orgs.Properties.Installations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Values: Values.Interface, Sendable {
        public protocol Interface {
            func update(org: Swift.String, _ request: GitHubContracts3.Orgs.Properties.Installations.Values.Request.UpdateOrgRequest) async throws(GitHub.Failure)
            func update(org: Swift.String, propertyName: Swift.String, _ request: GitHubContracts3.Orgs.Properties.Installations.Values.Request.UpdateOrgPropertyName) async throws(GitHub.Failure)
            func delete(org: Swift.String, propertyName: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts3.Orgs.Properties.Installations.Values: HTTP.Interface {}

extension GitHubContracts3.Orgs.Properties.Installations.Values.UpdateOrgRequest: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "orgs"
        \.org
        "properties/installations/values"
        HTTP.Body.json(GitHubContracts3.Orgs.Properties.Installations.Values.Request.UpdateOrgRequest.self)
    }
}

extension GitHubContracts3.Orgs.Properties.Installations.Values.UpdateOrgPropertyName: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "orgs"
        \.org
        "properties/installations/values"
        \.propertyName
        HTTP.Body.json(GitHubContracts3.Orgs.Properties.Installations.Values.Request.UpdateOrgPropertyName.self)
    }
}

extension GitHubContracts3.Orgs.Properties.Installations.Values.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "properties/installations/values"
        \.propertyName
    }
}

extension GitHubContracts3.Orgs.Properties.Installations.Values {
    public enum Request {}
}

extension GitHubContracts3.Orgs.Properties.Installations.Values.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOrgRequest: Hashable, Sendable, JSON.Coded {
        public var repositoryNames: [Swift.String]
        public var properties: [GitHub.CustomPropertyValue]

        public init(repositoryNames: [Swift.String], properties: [GitHub.CustomPropertyValue]) {
            self.repositoryNames = repositoryNames
            self.properties = properties
        }
    }
}

extension GitHubContracts3.Orgs.Properties.Installations.Values.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOrgPropertyName: Hashable, Sendable, JSON.Coded {
        public var repositoryValues: [GitHub.RepositoryExternalPropertyPayload]

        public init(repositoryValues: [GitHub.RepositoryExternalPropertyPayload]) {
            self.repositoryValues = repositoryValues
        }
    }
}
