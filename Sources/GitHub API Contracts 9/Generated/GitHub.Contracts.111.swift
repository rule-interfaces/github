public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            var invitations: GitHubContracts9.Teams.Invitations { get }
            var members: GitHubContracts9.Teams.Members { get }
            var memberships: GitHubContracts9.Teams.Memberships { get }
            var repos: GitHubContracts9.Teams.Repos { get }
            var teams: GitHubContracts9.Teams.Teams { get }
            func get(teamId: Int64) async throws(GitHub.Failure) -> GitHub.TeamFull
            func update(teamId: Int64, _ request: GitHubContracts9.Teams.Request.Update) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.TeamFull>
            func delete(teamId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts9.Teams: HTTP.Interface {}

extension GitHubContracts9.Teams.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "teams"
        \.teamId
    }
}

extension GitHubContracts9.Teams.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "teams"
        \.teamId
        HTTP.Body.json(GitHubContracts9.Teams.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<GitHub.TeamFull.Codec>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(GitHub.TeamFull.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts9.Teams.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "teams"
        \.teamId
    }
}

extension GitHubContracts9.Teams {
    public enum Request {}
}

extension GitHubContracts9.Teams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var description: Swift.String?
        public var privacy: GitHubContracts9.Teams.Request.Update.Privacy?
        public var notificationSetting: GitHubContracts9.Teams.Request.Update.NotificationSetting?
        public var permission: GitHubContracts9.Teams.Request.Update.Permission?
        public var parentTeamId: Int64?
        public var parentTeamSlug: Swift.String?

        public init(
            name: Swift.String,
            description: Swift.String? = nil,
            privacy: GitHubContracts9.Teams.Request.Update.Privacy? = nil,
            notificationSetting: GitHubContracts9.Teams.Request.Update.NotificationSetting? = nil,
            permission: GitHubContracts9.Teams.Request.Update.Permission? = nil,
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

extension GitHubContracts9.Teams.Request.Update.Privacy {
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

extension GitHubContracts9.Teams.Request.Update.NotificationSetting {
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

extension GitHubContracts9.Teams.Request.Update.Permission {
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

extension GitHubContracts9.Teams.Request.Update {
    public enum Privacy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case secret
        case closed
        case other(Swift.String)
    }
}

extension GitHubContracts9.Teams.Request.Update {
    public enum NotificationSetting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notificationsEnabled
        case notificationsDisabled
        case other(Swift.String)
    }
}

extension GitHubContracts9.Teams.Request.Update {
    public enum Permission: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pull
        case push
        case admin
        case other(Swift.String)
    }
}
