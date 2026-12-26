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

extension GitHubContracts2.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IssueTypes: IssueTypes.Interface, Sendable {
        public protocol Interface {
            func list(org: Swift.String) async throws(GitHub.Failure) -> [GitHub.IssueType?]
            func create(org: Swift.String, _ request: GitHubContracts2.Orgs.IssueTypes.Request.Create) async throws(GitHub.Failure) -> GitHub.IssueType?
            func replace(org: Swift.String, issueTypeId: Int64, _ request: GitHubContracts2.Orgs.IssueTypes.Request.Replace) async throws(GitHub.Failure) -> GitHub.IssueType?
            func delete(org: Swift.String, issueTypeId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts2.Orgs.IssueTypes: HTTP.Interface {}

extension GitHubContracts2.Orgs.IssueTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "issue-types"
    }
}

extension GitHubContracts2.Orgs.IssueTypes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "issue-types"
        HTTP.Body.json(GitHubContracts2.Orgs.IssueTypes.Request.Create.self)
    }
}

extension GitHubContracts2.Orgs.IssueTypes.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "issue-types"
        \.issueTypeId
        HTTP.Body.json(GitHubContracts2.Orgs.IssueTypes.Request.Replace.self)
    }
}

extension GitHubContracts2.Orgs.IssueTypes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "issue-types"
        \.issueTypeId
    }
}

extension GitHubContracts2.Orgs.IssueTypes {
    public enum Request {}
}

extension GitHubContracts2.Orgs.IssueTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var isEnabled: Bool
        public var description: Swift.String?
        public var color: GitHubContracts2.Orgs.IssueTypes.Request.Create.Color?

        public init(name: Swift.String, isEnabled: Bool, description: Swift.String? = nil, color: GitHubContracts2.Orgs.IssueTypes.Request.Create.Color? = nil) {
            self.name = name
            self.isEnabled = isEnabled
            self.description = description
            self.color = color
        }
    }
}

extension GitHubContracts2.Orgs.IssueTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var isEnabled: Bool
        public var description: Swift.String?
        public var color: GitHubContracts2.Orgs.IssueTypes.Request.Replace.Color?

        public init(name: Swift.String, isEnabled: Bool, description: Swift.String? = nil, color: GitHubContracts2.Orgs.IssueTypes.Request.Replace.Color? = nil) {
            self.name = name
            self.isEnabled = isEnabled
            self.description = description
            self.color = color
        }
    }
}

extension GitHubContracts2.Orgs.IssueTypes.Request.Create.Color {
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

extension GitHubContracts2.Orgs.IssueTypes.Request.Create {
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

extension GitHubContracts2.Orgs.IssueTypes.Request.Replace.Color {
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

extension GitHubContracts2.Orgs.IssueTypes.Request.Replace {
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
