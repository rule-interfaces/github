public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts2.Orgs.CopilotSpaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Collaborators: Collaborators.Interface, Sendable {
        public protocol Interface {
            func get(org: Swift.String, spaceNumber: Int64) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Reply.Get
            func create(
                org: Swift.String,
                spaceNumber: Int64,
                _ request: GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request.Create
            ) async throws(GitHub.Failure) -> GitHub.CopilotSpaceCollaborator
            func replace(
                org: Swift.String,
                spaceNumber: Int64,
                actorType: Swift.String,
                actorIdentifier: Swift.String,
                _ request: GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request.Replace
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.CopilotSpaceCollaborator?>
            func delete(org: Swift.String, spaceNumber: Int64, actorType: Swift.String, actorIdentifier: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Collaborators: HTTP.Interface {}

extension GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "copilot-spaces"
        \.spaceNumber
        "collaborators"
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "copilot-spaces"
        \.spaceNumber
        "collaborators"
        HTTP.Body.json(GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request.Create.self)
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "copilot-spaces"
        \.spaceNumber
        "collaborators"
        \.actorType
        \.actorIdentifier
        HTTP.Body.json(GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<GitHub.CopilotSpaceCollaborator.Codec>>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(GitHub.CopilotSpaceCollaborator.coder))), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "copilot-spaces"
        \.spaceNumber
        "collaborators"
        \.actorType
        \.actorIdentifier
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Collaborators {
    public enum Request {}
}

extension GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var actorType: GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request.Create.ActorType
        public var actorIdentifier: Swift.String
        public var role: GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request.Create.Role

        public init(
            actorType: GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request.Create.ActorType,
            actorIdentifier: Swift.String,
            role: GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request.Create.Role
        ) {
            self.actorType = actorType
            self.actorIdentifier = actorIdentifier
            self.role = role
        }
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var role: GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request.Replace.Role

        public init(role: GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request.Replace.Role) {
            self.role = role
        }
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Collaborators {
    public enum Reply {}
}

extension GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var collaborators: [GitHub.CopilotSpaceCollaborator]

        public init(collaborators: [GitHub.CopilotSpaceCollaborator]) {
            self.collaborators = collaborators
        }
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request.Create.ActorType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "User": .user
            case "Team": .team
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .user: "User"
        case .team: "Team"
        case .other(let value): value
        }
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request.Create.Role {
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

extension GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request.Create {
    public enum ActorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case team
        case other(Swift.String)
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request.Create {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reader
        case writer
        case admin
        case other(Swift.String)
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request.Replace.Role {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "reader": .reader
            case "writer": .writer
            case "admin": .admin
            case "no_access": .noAccess
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .reader: "reader"
        case .writer: "writer"
        case .admin: "admin"
        case .noAccess: "no_access"
        case .other(let value): value
        }
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request.Replace {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reader
        case writer
        case admin
        case noAccess
        case other(Swift.String)
    }
}
