public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    public enum CopilotSpaceCollaborator: Hashable, Sendable, JSON.Coded {
        indirect case user(GitHub.CopilotSpaceCollaborator.User)
        indirect case team(GitHub.CopilotSpaceCollaborator.Team)
        case other(JSON)
    }
}

extension GitHub.CopilotSpaceCollaborator.User.ActorType {
    public var description: Swift.String { rawValue }
}

extension GitHub.CopilotSpaceCollaborator.User.Role {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "reader": .reader
            case "writer": .writer
            case "admin": .admin
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .reader: "reader"
        case .writer: "writer"
        case .admin: "admin"
        case .other(let value): value
        }
    }
}

extension GitHub.CopilotSpaceCollaborator.User {
    public enum ActorType: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user = "User"
    }
}

extension GitHub.CopilotSpaceCollaborator.User {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reader
        case writer
        case admin
        case other(Swift.String)
    }
}

extension GitHub.CopilotSpaceCollaborator.Team.ActorType {
    public var description: Swift.String { rawValue }
}

extension GitHub.CopilotSpaceCollaborator.Team.Role {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "reader": .reader
            case "writer": .writer
            case "admin": .admin
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .reader: "reader"
        case .writer: "writer"
        case .admin: "admin"
        case .other(let value): value
        }
    }
}

extension GitHub.CopilotSpaceCollaborator.Team.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.CopilotSpaceCollaborator.Team {
    public enum ActorType: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team = "Team"
    }
}

extension GitHub.CopilotSpaceCollaborator.Team {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reader
        case writer
        case admin
        case other(Swift.String)
    }
}

extension GitHub.CopilotSpaceCollaborator.Team {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team = "Team"
    }
}

extension GitHub.CopilotSpaceCollaborator {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["actor_type"] == .string("Team") && json["type"] == .string("Team") { return .team(try GitHub.CopilotSpaceCollaborator.Team.coder.parse(json: json)) }
                if json.isObject && json["actor_type"] == .string("User") { return .user(try GitHub.CopilotSpaceCollaborator.User.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try GitHub.CopilotSpaceCollaborator.User.coder.json(value)
                case .team(let value): try GitHub.CopilotSpaceCollaborator.Team.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.CopilotSpaceCollaborator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var login: Swift.String
        public var id: Int64
        public var nodeId: Swift.String
        public var avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var followersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var followingUrl: Swift.String
        public var gistsUrl: Swift.String
        public var starredUrl: Swift.String
        public var subscriptionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var organizationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var eventsUrl: Swift.String
        public var receivedEventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var type: Swift.String
        public var siteAdmin: Bool
        public let actorType: GitHub.CopilotSpaceCollaborator.User.ActorType
        public var role: GitHub.CopilotSpaceCollaborator.User.Role
        public var name: Swift.String?
        public var email: Swift.String?
        public var gravatarId: Swift.String?
        public var starredAt: Swift.String?
        public var userViewType: Swift.String?

        public init(
            login: Swift.String,
            id: Int64,
            nodeId: Swift.String,
            avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            followersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            followingUrl: Swift.String,
            gistsUrl: Swift.String,
            starredUrl: Swift.String,
            subscriptionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            organizationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            eventsUrl: Swift.String,
            receivedEventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            type: Swift.String,
            siteAdmin: Bool,
            role: GitHub.CopilotSpaceCollaborator.User.Role,
            name: Swift.String? = nil,
            email: Swift.String? = nil,
            gravatarId: Swift.String? = nil,
            starredAt: Swift.String? = nil,
            userViewType: Swift.String? = nil
        ) {
            self.login = login
            self.id = id
            self.nodeId = nodeId
            self.avatarUrl = avatarUrl
            self.url = url
            self.htmlUrl = htmlUrl
            self.followersUrl = followersUrl
            self.followingUrl = followingUrl
            self.gistsUrl = gistsUrl
            self.starredUrl = starredUrl
            self.subscriptionsUrl = subscriptionsUrl
            self.organizationsUrl = organizationsUrl
            self.reposUrl = reposUrl
            self.eventsUrl = eventsUrl
            self.receivedEventsUrl = receivedEventsUrl
            self.type = type
            self.siteAdmin = siteAdmin
            self.role = role
            self.name = name
            self.email = email
            self.gravatarId = gravatarId
            self.starredAt = starredAt
            self.userViewType = userViewType
            self.actorType = .user
        }

        private init(
            login: Swift.String,
            id: Int64,
            nodeId: Swift.String,
            avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            followersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            followingUrl: Swift.String,
            gistsUrl: Swift.String,
            starredUrl: Swift.String,
            subscriptionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            organizationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            eventsUrl: Swift.String,
            receivedEventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            type: Swift.String,
            siteAdmin: Bool,
            actorType: GitHub.CopilotSpaceCollaborator.User.ActorType,
            role: GitHub.CopilotSpaceCollaborator.User.Role,
            name: Swift.String?,
            email: Swift.String?,
            gravatarId: Swift.String?,
            starredAt: Swift.String?,
            userViewType: Swift.String?
        ) {
            self.login = login
            self.id = id
            self.nodeId = nodeId
            self.avatarUrl = avatarUrl
            self.url = url
            self.htmlUrl = htmlUrl
            self.followersUrl = followersUrl
            self.followingUrl = followingUrl
            self.gistsUrl = gistsUrl
            self.starredUrl = starredUrl
            self.subscriptionsUrl = subscriptionsUrl
            self.organizationsUrl = organizationsUrl
            self.reposUrl = reposUrl
            self.eventsUrl = eventsUrl
            self.receivedEventsUrl = receivedEventsUrl
            self.type = type
            self.siteAdmin = siteAdmin
            self.actorType = actorType
            self.role = role
            self.name = name
            self.email = email
            self.gravatarId = gravatarId
            self.starredAt = starredAt
            self.userViewType = userViewType
        }
    }
}

extension GitHub.CopilotSpaceCollaborator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Team: Hashable, Sendable, JSON.Coded {
        public let actorType: GitHub.CopilotSpaceCollaborator.Team.ActorType
        public var role: GitHub.CopilotSpaceCollaborator.Team.Role
        public var id: Int64
        public var nodeId: Swift.String
        public var name: Swift.String
        public var slug: Swift.String
        public let type: GitHub.CopilotSpaceCollaborator.Team.TypeValue
        public var description: Swift.String?
        public var privacy: Swift.String?
        public var notificationSetting: Swift.String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var membersUrl: Swift.String?
        public var repositoriesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var organizationId: Int64?
        public var parent: JSON?

        public init(
            role: GitHub.CopilotSpaceCollaborator.Team.Role,
            id: Int64,
            nodeId: Swift.String,
            name: Swift.String,
            slug: Swift.String,
            description: Swift.String? = nil,
            privacy: Swift.String? = nil,
            notificationSetting: Swift.String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            membersUrl: Swift.String? = nil,
            repositoriesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            organizationId: Int64? = nil,
            parent: JSON? = nil
        ) {
            self.role = role
            self.id = id
            self.nodeId = nodeId
            self.name = name
            self.slug = slug
            self.description = description
            self.privacy = privacy
            self.notificationSetting = notificationSetting
            self.url = url
            self.htmlUrl = htmlUrl
            self.membersUrl = membersUrl
            self.repositoriesUrl = repositoriesUrl
            self.organizationId = organizationId
            self.parent = parent
            self.actorType = .team
            self.type = .team
        }

        private init(
            actorType: GitHub.CopilotSpaceCollaborator.Team.ActorType,
            role: GitHub.CopilotSpaceCollaborator.Team.Role,
            id: Int64,
            nodeId: Swift.String,
            name: Swift.String,
            slug: Swift.String,
            type: GitHub.CopilotSpaceCollaborator.Team.TypeValue,
            description: Swift.String?,
            privacy: Swift.String?,
            notificationSetting: Swift.String?,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            membersUrl: Swift.String?,
            repositoriesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            organizationId: Int64?,
            parent: JSON?
        ) {
            self.actorType = actorType
            self.role = role
            self.id = id
            self.nodeId = nodeId
            self.name = name
            self.slug = slug
            self.type = type
            self.description = description
            self.privacy = privacy
            self.notificationSetting = notificationSetting
            self.url = url
            self.htmlUrl = htmlUrl
            self.membersUrl = membersUrl
            self.repositoriesUrl = repositoriesUrl
            self.organizationId = organizationId
            self.parent = parent
        }
    }
}
