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

extension GitHubContracts10.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IssueTypes: IssueTypes.Interface, Sendable {
        public protocol Interface {
            func list() async throws(GitHub.Failure) -> [GitHub.IssueType?]
            func create(_ request: GitHubContracts10.User.IssueTypes.Request.Create) async throws(GitHub.Failure) -> GitHub.IssueType?
            func replace(issueTypeId: Int64, _ request: GitHubContracts10.User.IssueTypes.Request.Replace) async throws(GitHub.Failure) -> GitHub.IssueType?
            func delete(issueTypeId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts10.User.IssueTypes: HTTP.Interface {}

extension GitHubContracts10.User.IssueTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/issue-types"
    }
}

extension GitHubContracts10.User.IssueTypes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user/issue-types"
        HTTP.Body.json(GitHubContracts10.User.IssueTypes.Request.Create.self)
    }
}

extension GitHubContracts10.User.IssueTypes.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "user/issue-types"
        \.issueTypeId
        HTTP.Body.json(GitHubContracts10.User.IssueTypes.Request.Replace.self)
    }
}

extension GitHubContracts10.User.IssueTypes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "user/issue-types"
        \.issueTypeId
    }
}

extension GitHubContracts10.User.IssueTypes {
    public enum Request {}
}

extension GitHubContracts10.User.IssueTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var isEnabled: Bool
        public var description: Swift.String?
        public var color: GitHubContracts10.User.IssueTypes.Request.Create.Color?

        public init(name: Swift.String, isEnabled: Bool, description: Swift.String? = nil, color: GitHubContracts10.User.IssueTypes.Request.Create.Color? = nil) {
            self.name = name
            self.isEnabled = isEnabled
            self.description = description
            self.color = color
        }
    }
}

extension GitHubContracts10.User.IssueTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var isEnabled: Bool
        public var description: Swift.String?
        public var color: GitHubContracts10.User.IssueTypes.Request.Replace.Color?

        public init(name: Swift.String, isEnabled: Bool, description: Swift.String? = nil, color: GitHubContracts10.User.IssueTypes.Request.Replace.Color? = nil) {
            self.name = name
            self.isEnabled = isEnabled
            self.description = description
            self.color = color
        }
    }
}

extension GitHubContracts10.User.IssueTypes.Request.Create.Color {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "gray": .gray
            case "blue": .blue
            case "green": .green
            case "yellow": .yellow
            case "orange": .orange
            case "red": .red
            case "pink": .pink
            case "purple": .purple
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .gray: "gray"
        case .blue: "blue"
        case .green: "green"
        case .yellow: "yellow"
        case .orange: "orange"
        case .red: "red"
        case .pink: "pink"
        case .purple: "purple"
        case .other(let value): value
        }
    }
}

extension GitHubContracts10.User.IssueTypes.Request.Create {
    public enum Color: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gray
        case blue
        case green
        case yellow
        case orange
        case red
        case pink
        case purple
        case other(Swift.String)
    }
}

extension GitHubContracts10.User.IssueTypes.Request.Replace.Color {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "gray": .gray
            case "blue": .blue
            case "green": .green
            case "yellow": .yellow
            case "orange": .orange
            case "red": .red
            case "pink": .pink
            case "purple": .purple
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .gray: "gray"
        case .blue: "blue"
        case .green: "green"
        case .yellow: "yellow"
        case .orange: "orange"
        case .red: "red"
        case .pink: "pink"
        case .purple: "purple"
        case .other(let value): value
        }
    }
}

extension GitHubContracts10.User.IssueTypes.Request.Replace {
    public enum Color: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gray
        case blue
        case green
        case yellow
        case orange
        case red
        case pink
        case purple
        case other(Swift.String)
    }
}
