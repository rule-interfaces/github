import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts3.Orgs.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NetworkConfigurations: NetworkConfigurations.Interface, Sendable {
        public protocol Interface {
            func list(
                org: Swift.String,
                _ query: GitHubContracts3.Orgs.Settings.NetworkConfigurations.Request.ListQuery
            ) async throws(GitHub.Failure)
                -> HTTP.Reply.Message<GitHubContracts3.Orgs.Settings.NetworkConfigurations.Reply.ListHeaders, GitHubContracts3.Orgs.Settings.NetworkConfigurations.Reply.List>
            func create(org: Swift.String, _ request: GitHubContracts3.Orgs.Settings.NetworkConfigurations.Request.Create) async throws(GitHub.Failure) -> GitHub.NetworkConfiguration
            func get(
                org: Swift.String,
                networkConfigurationId: Swift.String
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.Settings.NetworkConfigurations.Reply.GetHeaders, GitHub.NetworkConfiguration>
            func update(
                org: Swift.String,
                networkConfigurationId: Swift.String,
                _ request: GitHubContracts3.Orgs.Settings.NetworkConfigurations.Request.Update
            ) async throws(GitHub.Failure) -> GitHub.NetworkConfiguration
            func delete(org: Swift.String, networkConfigurationId: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts3.Orgs.Settings.NetworkConfigurations: HTTP.Interface {}

extension GitHubContracts3.Orgs.Settings.NetworkConfigurations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "settings/network-configurations"
        HTTP.Query.form(GitHubContracts3.Orgs.Settings.NetworkConfigurations.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts3.Orgs.Settings.NetworkConfigurations.Reply.ListHeaders>,
                HTTP.Reply.JSON<GitHubContracts3.Orgs.Settings.NetworkConfigurations.Reply.List.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(GitHubContracts3.Orgs.Settings.NetworkConfigurations.Reply.ListHeaders.self),
                HTTP.Reply.JSON(GitHubContracts3.Orgs.Settings.NetworkConfigurations.Reply.List.coder)
            ),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts3.Orgs.Settings.NetworkConfigurations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "settings/network-configurations"
        HTTP.Body.json(GitHubContracts3.Orgs.Settings.NetworkConfigurations.Request.Create.self)
    }
}

extension GitHubContracts3.Orgs.Settings.NetworkConfigurations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "settings/network-configurations"
        \.networkConfigurationId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts3.Orgs.Settings.NetworkConfigurations.Reply.GetHeaders>, HTTP.Reply.JSON<GitHub.NetworkConfiguration.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts3.Orgs.Settings.NetworkConfigurations.Reply.GetHeaders.self), HTTP.Reply.JSON(GitHub.NetworkConfiguration.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts3.Orgs.Settings.NetworkConfigurations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "orgs"
        \.org
        "settings/network-configurations"
        \.networkConfigurationId
        HTTP.Body.json(GitHubContracts3.Orgs.Settings.NetworkConfigurations.Request.Update.self)
    }
}

extension GitHubContracts3.Orgs.Settings.NetworkConfigurations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "settings/network-configurations"
        \.networkConfigurationId
    }
}

extension GitHubContracts3.Orgs.Settings.NetworkConfigurations {
    public enum Request {}
}

extension GitHubContracts3.Orgs.Settings.NetworkConfigurations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?

        public init(perPage: Int64? = nil, page: Int64? = nil) {
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts3.Orgs.Settings.NetworkConfigurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var networkSettingsIds: [Swift.String]
        public var computeService: GitHubContracts3.Orgs.Settings.NetworkConfigurations.Request.Create.ComputeService?
        public var failoverNetworkSettingsIds: [Swift.String]?
        public var failoverNetworkEnabled: Bool?

        public init(
            name: Swift.String,
            networkSettingsIds: [Swift.String],
            computeService: GitHubContracts3.Orgs.Settings.NetworkConfigurations.Request.Create.ComputeService? = nil,
            failoverNetworkSettingsIds: [Swift.String]? = nil,
            failoverNetworkEnabled: Bool? = nil
        ) {
            self.name = name
            self.networkSettingsIds = networkSettingsIds
            self.computeService = computeService
            self.failoverNetworkSettingsIds = failoverNetworkSettingsIds
            self.failoverNetworkEnabled = failoverNetworkEnabled
        }
    }
}

extension GitHubContracts3.Orgs.Settings.NetworkConfigurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var computeService: GitHubContracts3.Orgs.Settings.NetworkConfigurations.Request.Update.ComputeService?
        public var networkSettingsIds: [Swift.String]?
        public var failoverNetworkSettingsIds: [Swift.String]?
        public var failoverNetworkEnabled: Bool?

        public init(
            name: Swift.String? = nil,
            computeService: GitHubContracts3.Orgs.Settings.NetworkConfigurations.Request.Update.ComputeService? = nil,
            networkSettingsIds: [Swift.String]? = nil,
            failoverNetworkSettingsIds: [Swift.String]? = nil,
            failoverNetworkEnabled: Bool? = nil
        ) {
            self.name = name
            self.computeService = computeService
            self.networkSettingsIds = networkSettingsIds
            self.failoverNetworkSettingsIds = failoverNetworkSettingsIds
            self.failoverNetworkEnabled = failoverNetworkEnabled
        }
    }
}

extension GitHubContracts3.Orgs.Settings.NetworkConfigurations {
    public enum Reply {}
}

extension GitHubContracts3.Orgs.Settings.NetworkConfigurations.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.Settings.NetworkConfigurations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var networkConfigurations: [GitHub.NetworkConfiguration]

        public init(totalCount: Int64, networkConfigurations: [GitHub.NetworkConfiguration]) {
            self.totalCount = totalCount
            self.networkConfigurations = networkConfigurations
        }
    }
}

extension GitHubContracts3.Orgs.Settings.NetworkConfigurations.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.Settings.NetworkConfigurations.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts3.Orgs.Settings.NetworkConfigurations.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.Settings.NetworkConfigurations.Request.Create.ComputeService {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "none": .none
            case "actions": .actions
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .none: "none"
        case .actions: "actions"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.Settings.NetworkConfigurations.Request.Create {
    public enum ComputeService: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case actions
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.Settings.NetworkConfigurations.Reply.GetHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts3.Orgs.Settings.NetworkConfigurations.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.Settings.NetworkConfigurations.Request.Update.ComputeService {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "none": .none
            case "actions": .actions
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .none: "none"
        case .actions: "actions"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.Settings.NetworkConfigurations.Request.Update {
    public enum ComputeService: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case actions
        case other(Swift.String)
    }
}
