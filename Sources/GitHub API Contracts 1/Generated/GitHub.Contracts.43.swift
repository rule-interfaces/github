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

extension GitHubContracts1.Orgs.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Variables: Variables.Interface, Sendable {
        public protocol Interface {
            var repositories: GitHubContracts1.Orgs.Actions.Variables.Repositories { get }
            func list(
                org: Swift.String,
                _ query: GitHubContracts1.Orgs.Actions.Variables.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts1.Orgs.Actions.Variables.Reply.ListHeaders, GitHubContracts1.Orgs.Actions.Variables.Reply.List>
            func create(org: Swift.String, _ request: GitHubContracts1.Orgs.Actions.Variables.Request.Create) async throws(GitHub.Failure)
            func get(org: Swift.String, name: Swift.String) async throws(GitHub.Failure) -> GitHub.OrganizationActionsVariable
            func update(org: Swift.String, name: Swift.String, _ request: GitHubContracts1.Orgs.Actions.Variables.Request.Update) async throws(GitHub.Failure)
            func delete(org: Swift.String, name: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Variables: HTTP.Interface {}

extension GitHubContracts1.Orgs.Actions.Variables.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/variables"
        HTTP.Query.form(GitHubContracts1.Orgs.Actions.Variables.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts1.Orgs.Actions.Variables.Reply.ListHeaders>,
                HTTP.Reply.JSON<GitHubContracts1.Orgs.Actions.Variables.Reply.List.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts1.Orgs.Actions.Variables.Reply.ListHeaders.self), HTTP.Reply.JSON(GitHubContracts1.Orgs.Actions.Variables.Reply.List.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts1.Orgs.Actions.Variables.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "actions/variables"
        HTTP.Body.json(GitHubContracts1.Orgs.Actions.Variables.Request.Create.self)
    }
}

extension GitHubContracts1.Orgs.Actions.Variables.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/variables"
        \.name
    }
}

extension GitHubContracts1.Orgs.Actions.Variables.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "orgs"
        \.org
        "actions/variables"
        \.name
        HTTP.Body.json(GitHubContracts1.Orgs.Actions.Variables.Request.Update.self)
    }
}

extension GitHubContracts1.Orgs.Actions.Variables.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "actions/variables"
        \.name
    }
}

extension GitHubContracts1.Orgs.Actions.Variables {
    public enum Request {}
}

extension GitHubContracts1.Orgs.Actions.Variables.Request {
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

extension GitHubContracts1.Orgs.Actions.Variables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var value: Swift.String
        public var visibility: GitHubContracts1.Orgs.Actions.Variables.Request.Create.Visibility
        public var selectedRepositoryIds: [Int64]?

        public init(name: Swift.String, value: Swift.String, visibility: GitHubContracts1.Orgs.Actions.Variables.Request.Create.Visibility, selectedRepositoryIds: [Int64]? = nil) {
            self.name = name
            self.value = value
            self.visibility = visibility
            self.selectedRepositoryIds = selectedRepositoryIds
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Variables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var value: Swift.String?
        public var visibility: GitHubContracts1.Orgs.Actions.Variables.Request.Update.Visibility?
        public var selectedRepositoryIds: [Int64]?

        public init(
            name: Swift.String? = nil,
            value: Swift.String? = nil,
            visibility: GitHubContracts1.Orgs.Actions.Variables.Request.Update.Visibility? = nil,
            selectedRepositoryIds: [Int64]? = nil
        ) {
            self.name = name
            self.value = value
            self.visibility = visibility
            self.selectedRepositoryIds = selectedRepositoryIds
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Variables {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.Actions.Variables.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Variables.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var variables: [GitHub.OrganizationActionsVariable]

        public init(totalCount: Int64, variables: [GitHub.OrganizationActionsVariable]) {
            self.totalCount = totalCount
            self.variables = variables
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Variables.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts1.Orgs.Actions.Variables.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Variables.Request.Create.Visibility {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "all": .all
            case "private": .`private`
            case "selected": .selected
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .all: "all"
        case .`private`: "private"
        case .selected: "selected"
        case .other(let value): value
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Variables.Request.Create {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case `private`
        case selected
        case other(Swift.String)
    }
}

extension GitHubContracts1.Orgs.Actions.Variables.Request.Update.Visibility {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "all": .all
            case "private": .`private`
            case "selected": .selected
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .all: "all"
        case .`private`: "private"
        case .selected: "selected"
        case .other(let value): value
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Variables.Request.Update {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case `private`
        case selected
        case other(Swift.String)
    }
}
