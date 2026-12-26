public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts10.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IssueFields: IssueFields.Interface, Sendable {
        public protocol Interface {
            func list() async throws(GitHub.Failure) -> [GitHub.UserIssueField?]
            func create(_ request: GitHubContracts10.User.IssueFields.Request.Create) async throws(GitHub.Failure) -> GitHub.UserIssueField?
            func update(issueFieldId: Int64, _ request: GitHubContracts10.User.IssueFields.Request.Update) async throws(GitHub.Failure) -> GitHub.UserIssueField?
            func delete(issueFieldId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts10.User.IssueFields: HTTP.Interface {}

extension GitHubContracts10.User.IssueFields.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/issue-fields"
    }
}

extension GitHubContracts10.User.IssueFields.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user/issue-fields"
        HTTP.Body.json(GitHubContracts10.User.IssueFields.Request.Create.self)
    }
}

extension GitHubContracts10.User.IssueFields.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "user/issue-fields"
        \.issueFieldId
        HTTP.Body.json(GitHubContracts10.User.IssueFields.Request.Update.self)
    }
}

extension GitHubContracts10.User.IssueFields.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "user/issue-fields"
        \.issueFieldId
    }
}

extension GitHubContracts10.User.IssueFields {
    public enum Request {}
}

extension GitHubContracts10.User.IssueFields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var dataType: GitHubContracts10.User.IssueFields.Request.Create.DataType
        public var description: Swift.String?
        public var visibility: GitHubContracts10.User.IssueFields.Request.Create.Visibility?
        public var options: [GitHubContracts10.User.IssueFields.Request.Create.Options]?

        public init(
            name: Swift.String,
            dataType: GitHubContracts10.User.IssueFields.Request.Create.DataType,
            description: Swift.String? = nil,
            visibility: GitHubContracts10.User.IssueFields.Request.Create.Visibility? = nil,
            options: [GitHubContracts10.User.IssueFields.Request.Create.Options]? = nil
        ) {
            self.name = name
            self.dataType = dataType
            self.description = description
            self.visibility = visibility
            self.options = options
        }
    }
}

extension GitHubContracts10.User.IssueFields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var description: Swift.String?
        public var visibility: GitHubContracts10.User.IssueFields.Request.Update.Visibility?
        public var options: [GitHubContracts10.User.IssueFields.Request.Update.Options]?

        public init(
            name: Swift.String? = nil,
            description: Swift.String? = nil,
            visibility: GitHubContracts10.User.IssueFields.Request.Update.Visibility? = nil,
            options: [GitHubContracts10.User.IssueFields.Request.Update.Options]? = nil
        ) {
            self.name = name
            self.description = description
            self.visibility = visibility
            self.options = options
        }
    }
}

extension GitHubContracts10.User.IssueFields.Request.Create.DataType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "text": .text
            case "date": .date
            case "single_select": .singleSelect
            case "multi_select": .multiSelect
            case "number": .number
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .text: "text"
        case .date: "date"
        case .singleSelect: "single_select"
        case .multiSelect: "multi_select"
        case .number: "number"
        case .other(let value): value
        }
    }
}

extension GitHubContracts10.User.IssueFields.Request.Create.Visibility {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "restricted": .restricted
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .restricted: "restricted"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension GitHubContracts10.User.IssueFields.Request.Create.Options.Color {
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

extension GitHubContracts10.User.IssueFields.Request.Create.Options {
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

extension GitHubContracts10.User.IssueFields.Request.Create {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case date
        case singleSelect
        case multiSelect
        case number
        case other(Swift.String)
    }
}

extension GitHubContracts10.User.IssueFields.Request.Create {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case restricted
        case all
        case other(Swift.String)
    }
}

extension GitHubContracts10.User.IssueFields.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var color: GitHubContracts10.User.IssueFields.Request.Create.Options.Color
        public var priority: Int64
        public var description: Swift.String?

        public init(name: Swift.String, color: GitHubContracts10.User.IssueFields.Request.Create.Options.Color, priority: Int64, description: Swift.String? = nil) {
            self.name = name
            self.color = color
            self.priority = priority
            self.description = description
        }
    }
}

extension GitHubContracts10.User.IssueFields.Request.Update.Visibility {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "restricted": .restricted
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .restricted: "restricted"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension GitHubContracts10.User.IssueFields.Request.Update.Options.Color {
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

extension GitHubContracts10.User.IssueFields.Request.Update.Options {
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

extension GitHubContracts10.User.IssueFields.Request.Update {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case restricted
        case all
        case other(Swift.String)
    }
}

extension GitHubContracts10.User.IssueFields.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var color: GitHubContracts10.User.IssueFields.Request.Update.Options.Color
        public var priority: Int64
        public var id: Int64?
        public var description: Swift.String?

        public init(name: Swift.String, color: GitHubContracts10.User.IssueFields.Request.Update.Options.Color, priority: Int64, id: Int64? = nil, description: Swift.String? = nil) {
            self.name = name
            self.color = color
            self.priority = priority
            self.id = id
            self.description = description
        }
    }
}
