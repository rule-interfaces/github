public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            func create(enterprise: Swift.String, _ request: GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations.Request.Create) async throws(GitHub.Failure)
            func delete(enterprise: Swift.String, _ request: GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations.Request.Delete) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations: HTTP.Interface {}

extension GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "enterprises"
        \.enterprise
        "copilot/policies/copilot_in_the_cloud/organizations"
        HTTP.Body.json(GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations.Request.Create.self)
    }
}

extension GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "enterprises"
        \.enterprise
        "copilot/policies/copilot_in_the_cloud/organizations"
        HTTP.Body.json(GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations.Request.Delete.self)
    }
}

extension GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations {
    public enum Request {}
}

extension GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organizations: [Swift.String]?
        public var customProperties: [GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations.Request.Create.CustomProperties]?

        public init(organizations: [Swift.String]? = nil, customProperties: [GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations.Request.Create.CustomProperties]? = nil) {
            self.organizations = organizations
            self.customProperties = customProperties
        }
    }
}

extension GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var organizations: [Swift.String]?
        public var customProperties: [GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations.Request.Delete.CustomProperties]?

        public init(organizations: [Swift.String]? = nil, customProperties: [GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations.Request.Delete.CustomProperties]? = nil) {
            self.organizations = organizations
            self.customProperties = customProperties
        }
    }
}

extension GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomProperties: Hashable, Sendable, JSON.Coded {
        public var propertyName: Swift.String
        public var values: [Swift.String]

        public init(propertyName: Swift.String, values: [Swift.String]) {
            self.propertyName = propertyName
            self.values = values
        }
    }
}

extension GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations.Request.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomProperties: Hashable, Sendable, JSON.Coded {
        public var propertyName: Swift.String
        public var values: [Swift.String]

        public init(propertyName: Swift.String, values: [Swift.String]) {
            self.propertyName = propertyName
            self.values = values
        }
    }
}
