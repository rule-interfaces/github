import Coder_Macros
public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts3.Orgs.Teams.Copilot {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Customizations: Customizations.Interface, Sendable {
        public protocol Interface {
            func get(org: Swift.String, teamSlug: Swift.String) async throws(GitHub.Failure) -> GitHubContracts3.Orgs.Teams.Copilot.Customizations.Reply.Get
            func replace(
                org: Swift.String,
                teamSlug: Swift.String,
                _ request: GitHubContracts3.Orgs.Teams.Copilot.Customizations.Request.Replace
            ) async throws(GitHub.Failure) -> GitHubContracts3.Orgs.Teams.Copilot.Customizations.Reply.Replace
            func delete(org: Swift.String, teamSlug: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts3.Orgs.Teams.Copilot.Customizations: HTTP.Interface {}

extension GitHubContracts3.Orgs.Teams.Copilot.Customizations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "teams"
        \.teamSlug
        "copilot/customizations"
    }
}

extension GitHubContracts3.Orgs.Teams.Copilot.Customizations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "teams"
        \.teamSlug
        "copilot/customizations"
        HTTP.Body.json(GitHubContracts3.Orgs.Teams.Copilot.Customizations.Request.Replace.self)
    }
}

extension GitHubContracts3.Orgs.Teams.Copilot.Customizations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "teams"
        \.teamSlug
        "copilot/customizations"
    }
}

extension GitHubContracts3.Orgs.Teams.Copilot.Customizations {
    public enum Request {}
}

extension GitHubContracts3.Orgs.Teams.Copilot.Customizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("pluginAssignments")
        public var pluginAssignments: [Swift.String: GitHubContracts3.Orgs.Teams.Copilot.Customizations.Request.Replace.PluginAssignments]?
        @Named("extraKnownMarketplaces")
        public var extraKnownMarketplaces: [Swift.String: JSON]?
        @Rest
        public var additional: [Swift.String: JSON]

        public init(
            pluginAssignments: [Swift.String: GitHubContracts3.Orgs.Teams.Copilot.Customizations.Request.Replace.PluginAssignments]? = nil,
            extraKnownMarketplaces: [Swift.String: JSON]? = nil,
            additional: [Swift.String: JSON] = [:]
        ) {
            self.pluginAssignments = pluginAssignments
            self.extraKnownMarketplaces = extraKnownMarketplaces
            self.additional = additional
        }
    }
}

extension GitHubContracts3.Orgs.Teams.Copilot.Customizations {
    public enum Reply {}
}

extension GitHubContracts3.Orgs.Teams.Copilot.Customizations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("pluginAssignments")
        public var pluginAssignments: [Swift.String: GitHubContracts3.Orgs.Teams.Copilot.Customizations.Reply.Get.PluginAssignments]?
        @Named("extraKnownMarketplaces")
        public var extraKnownMarketplaces: [Swift.String: JSON]?
        @Rest
        public var additional: [Swift.String: JSON]

        public init(
            pluginAssignments: [Swift.String: GitHubContracts3.Orgs.Teams.Copilot.Customizations.Reply.Get.PluginAssignments]? = nil,
            extraKnownMarketplaces: [Swift.String: JSON]? = nil,
            additional: [Swift.String: JSON] = [:]
        ) {
            self.pluginAssignments = pluginAssignments
            self.extraKnownMarketplaces = extraKnownMarketplaces
            self.additional = additional
        }
    }
}

extension GitHubContracts3.Orgs.Teams.Copilot.Customizations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("pluginAssignments")
        public var pluginAssignments: [Swift.String: GitHubContracts3.Orgs.Teams.Copilot.Customizations.Reply.Replace.PluginAssignments]?
        @Named("extraKnownMarketplaces")
        public var extraKnownMarketplaces: [Swift.String: JSON]?
        @Rest
        public var additional: [Swift.String: JSON]

        public init(
            pluginAssignments: [Swift.String: GitHubContracts3.Orgs.Teams.Copilot.Customizations.Reply.Replace.PluginAssignments]? = nil,
            extraKnownMarketplaces: [Swift.String: JSON]? = nil,
            additional: [Swift.String: JSON] = [:]
        ) {
            self.pluginAssignments = pluginAssignments
            self.extraKnownMarketplaces = extraKnownMarketplaces
            self.additional = additional
        }
    }
}

extension GitHubContracts3.Orgs.Teams.Copilot.Customizations.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PluginAssignments: Hashable, Sendable, JSON.Coded {
        public var state: Swift.String?

        public init(state: Swift.String? = nil) {
            self.state = state
        }
    }
}

extension GitHubContracts3.Orgs.Teams.Copilot.Customizations.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PluginAssignments: Hashable, Sendable, JSON.Coded {
        public var state: Swift.String?

        public init(state: Swift.String? = nil) {
            self.state = state
        }
    }
}

extension GitHubContracts3.Orgs.Teams.Copilot.Customizations.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PluginAssignments: Hashable, Sendable, JSON.Coded {
        public var state: Swift.String?

        public init(state: Swift.String? = nil) {
            self.state = state
        }
    }
}
