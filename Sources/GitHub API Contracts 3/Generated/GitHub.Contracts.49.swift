import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_2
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

extension GitHubContracts3.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            var copilot: GitHubContracts3.Orgs.Teams.Copilot { get }
            var invitations: GitHubContracts3.Orgs.Teams.Invitations { get }
            var members: GitHubContracts3.Orgs.Teams.Members { get }
            var memberships: GitHubContracts3.Orgs.Teams.Memberships { get }
            var repos: GitHubContracts3.Orgs.Teams.Repos { get }
            var teams: GitHubContracts3.Orgs.Teams.Teams { get }
            func list(
                org: Swift.String,
                _ query: GitHubContracts3.Orgs.Teams.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.Teams.Reply.ListHeaders, [GitHub.Team]>
            func create(org: Swift.String, _ request: GitHubContracts3.Orgs.Teams.Request.Create) async throws(GitHub.Failure) -> GitHub.TeamFull
            func get(org: Swift.String, teamSlug: Swift.String) async throws(GitHub.Failure) -> GitHub.TeamFull
            func update(
                org: Swift.String,
                teamSlug: Swift.String,
                _ request: GitHubContracts3.Orgs.Teams.Request.Update
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.TeamFull>
            func delete(org: Swift.String, teamSlug: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts3.Orgs.Teams: HTTP.Interface {}

extension GitHubContracts3.Orgs.Teams.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "teams"
        HTTP.Query.form(GitHubContracts3.Orgs.Teams.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts3.Orgs.Teams.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.Team].Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts3.Orgs.Teams.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.Team].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts3.Orgs.Teams.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "teams"
        HTTP.Body.json(GitHubContracts3.Orgs.Teams.Request.Create.self)
    }
}

extension GitHubContracts3.Orgs.Teams.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "teams"
        \.teamSlug
    }
}

extension GitHubContracts3.Orgs.Teams.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "orgs"
        \.org
        "teams"
        \.teamSlug
        HTTP.Body.json(GitHubContracts3.Orgs.Teams.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<GitHub.TeamFull.Codec>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(GitHub.TeamFull.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts3.Orgs.Teams.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "teams"
        \.teamSlug
    }
}

extension GitHubContracts3.Orgs.Teams {
    public enum Request {}
}

extension GitHubContracts3.Orgs.Teams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var teamType: GitHubContracts3.Orgs.Teams.Request.ListQuery.TeamType?

        public init(perPage: Int64? = nil, page: Int64? = nil, teamType: GitHubContracts3.Orgs.Teams.Request.ListQuery.TeamType? = nil) {
            self.perPage = perPage
            self.page = page
            self.teamType = teamType
        }
    }
}

extension GitHubContracts3.Orgs.Teams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var description: Swift.String?
        public var maintainers: [Swift.String]?
        public var repoNames: [Swift.String]?
        public var privacy: GitHubContracts3.Orgs.Teams.Request.Create.Privacy?
        public var notificationSetting: GitHubContracts3.Orgs.Teams.Request.Create.NotificationSetting?
        public var permission: GitHubContracts3.Orgs.Teams.Request.Create.Permission?
        public var parentTeamId: Int64?
        public var parentTeamSlug: Swift.String?

        public init(
            name: Swift.String,
            description: Swift.String? = nil,
            maintainers: [Swift.String]? = nil,
            repoNames: [Swift.String]? = nil,
            privacy: GitHubContracts3.Orgs.Teams.Request.Create.Privacy? = nil,
            notificationSetting: GitHubContracts3.Orgs.Teams.Request.Create.NotificationSetting? = nil,
            permission: GitHubContracts3.Orgs.Teams.Request.Create.Permission? = nil,
            parentTeamId: Int64? = nil,
            parentTeamSlug: Swift.String? = nil
        ) {
            self.name = name
            self.description = description
            self.maintainers = maintainers
            self.repoNames = repoNames
            self.privacy = privacy
            self.notificationSetting = notificationSetting
            self.permission = permission
            self.parentTeamId = parentTeamId
            self.parentTeamSlug = parentTeamSlug
        }
    }
}

extension GitHubContracts3.Orgs.Teams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var description: Swift.String?
        public var privacy: GitHubContracts3.Orgs.Teams.Request.Update.Privacy?
        public var notificationSetting: GitHubContracts3.Orgs.Teams.Request.Update.NotificationSetting?
        public var permission: GitHubContracts3.Orgs.Teams.Request.Update.Permission?
        public var parentTeamId: Int64?
        public var parentTeamSlug: Swift.String?

        public init(
            name: Swift.String? = nil,
            description: Swift.String? = nil,
            privacy: GitHubContracts3.Orgs.Teams.Request.Update.Privacy? = nil,
            notificationSetting: GitHubContracts3.Orgs.Teams.Request.Update.NotificationSetting? = nil,
            permission: GitHubContracts3.Orgs.Teams.Request.Update.Permission? = nil,
            parentTeamId: Int64? = nil,
            parentTeamSlug: Swift.String? = nil
        ) {
            self.name = name
            self.description = description
            self.privacy = privacy
            self.notificationSetting = notificationSetting
            self.permission = permission
            self.parentTeamId = parentTeamId
            self.parentTeamSlug = parentTeamSlug
        }
    }
}

extension GitHubContracts3.Orgs.Teams {
    public enum Reply {}
}

extension GitHubContracts3.Orgs.Teams.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.Teams.Request.ListQuery.TeamType {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts3.Orgs.Teams.Request.ListQuery {
    public enum TeamType: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case enterprise
        case organization
    }
}

extension GitHubContracts3.Orgs.Teams.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts3.Orgs.Teams.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.Teams.Request.Create.Privacy {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "secret": .secret
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .secret: "secret"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.Teams.Request.Create.NotificationSetting {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "notifications_enabled": .notificationsEnabled
            case "notifications_disabled": .notificationsDisabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .notificationsEnabled: "notifications_enabled"
        case .notificationsDisabled: "notifications_disabled"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.Teams.Request.Create.Permission {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "pull": .pull
            case "push": .push
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .pull: "pull"
        case .push: "push"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.Teams.Request.Create {
    public enum Privacy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case secret
        case closed
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.Teams.Request.Create {
    public enum NotificationSetting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notificationsEnabled
        case notificationsDisabled
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.Teams.Request.Create {
    public enum Permission: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pull
        case push
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.Teams.Request.Update.Privacy {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "secret": .secret
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .secret: "secret"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.Teams.Request.Update.NotificationSetting {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "notifications_enabled": .notificationsEnabled
            case "notifications_disabled": .notificationsDisabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .notificationsEnabled: "notifications_enabled"
        case .notificationsDisabled: "notifications_disabled"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.Teams.Request.Update.Permission {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "pull": .pull
            case "push": .push
            case "admin": .admin
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .pull: "pull"
        case .push: "push"
        case .admin: "admin"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.Teams.Request.Update {
    public enum Privacy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case secret
        case closed
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.Teams.Request.Update {
    public enum NotificationSetting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notificationsEnabled
        case notificationsDisabled
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.Teams.Request.Update {
    public enum Permission: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pull
        case push
        case admin
        case other(Swift.String)
    }
}
