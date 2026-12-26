public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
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
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHubContracts6.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Milestones: Milestones.Interface, Sendable {
        public protocol Interface {
            var labels: GitHubContracts6.Repos.Milestones.Labels { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts6.Repos.Milestones.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Milestones.Reply.ListHeaders, [GitHub.Milestone]>
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts6.Repos.Milestones.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Milestones.Reply.CreateHeaders, GitHub.Milestone>
            func get(owner: Swift.String, repo: Swift.String, milestoneNumber: Int64) async throws(GitHub.Failure) -> GitHub.Milestone
            func update(owner: Swift.String, repo: Swift.String, milestoneNumber: Int64, _ request: GitHubContracts6.Repos.Milestones.Request.Update) async throws(GitHub.Failure) -> GitHub.Milestone
            func delete(owner: Swift.String, repo: Swift.String, milestoneNumber: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts6.Repos.Milestones: HTTP.Interface {}

extension GitHubContracts6.Repos.Milestones.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "milestones"
        HTTP.Query.form(GitHubContracts6.Repos.Milestones.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Milestones.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.Milestone].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Milestones.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.Milestone].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Milestones.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "milestones"
        HTTP.Body.json(GitHubContracts6.Repos.Milestones.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Milestones.Reply.CreateHeaders>, HTTP.Reply.JSON<GitHub.Milestone.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Milestones.Reply.CreateHeaders.self), HTTP.Reply.JSON(GitHub.Milestone.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Milestones.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "milestones"
        \.milestoneNumber
    }
}

extension GitHubContracts6.Repos.Milestones.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "milestones"
        \.milestoneNumber
        HTTP.Body.json(GitHubContracts6.Repos.Milestones.Request.Update.self)
    }
}

extension GitHubContracts6.Repos.Milestones.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "milestones"
        \.milestoneNumber
    }
}

extension GitHubContracts6.Repos.Milestones {
    public enum Request {}
}

extension GitHubContracts6.Repos.Milestones.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var state: GitHubContracts6.Repos.Milestones.Request.ListQuery.State?
        public var sort: GitHubContracts6.Repos.Milestones.Request.ListQuery.Sort?
        public var direction: GitHubContracts6.Repos.Milestones.Request.ListQuery.Direction?
        public var perPage: Int64?
        public var page: Int64?

        public init(
            state: GitHubContracts6.Repos.Milestones.Request.ListQuery.State? = nil,
            sort: GitHubContracts6.Repos.Milestones.Request.ListQuery.Sort? = nil,
            direction: GitHubContracts6.Repos.Milestones.Request.ListQuery.Direction? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil
        ) {
            self.state = state
            self.sort = sort
            self.direction = direction
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts6.Repos.Milestones.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: Swift.String
        public var state: GitHubContracts6.Repos.Milestones.Request.Create.State?
        public var description: Swift.String?
        public var dueOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            title: Swift.String,
            state: GitHubContracts6.Repos.Milestones.Request.Create.State? = nil,
            description: Swift.String? = nil,
            dueOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.title = title
            self.state = state
            self.description = description
            self.dueOn = dueOn
        }
    }
}

extension GitHubContracts6.Repos.Milestones.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: Swift.String?
        public var state: GitHubContracts6.Repos.Milestones.Request.Update.State?
        public var description: Swift.String?
        public var dueOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            title: Swift.String? = nil,
            state: GitHubContracts6.Repos.Milestones.Request.Update.State? = nil,
            description: Swift.String? = nil,
            dueOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.title = title
            self.state = state
            self.description = description
            self.dueOn = dueOn
        }
    }
}

extension GitHubContracts6.Repos.Milestones {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Milestones.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Milestones.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts6.Repos.Milestones.Request.ListQuery.State {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts6.Repos.Milestones.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts6.Repos.Milestones.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts6.Repos.Milestones.Request.ListQuery {
    public enum State: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case closed
        case all
    }
}

extension GitHubContracts6.Repos.Milestones.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dueOn = "due_on"
        case completeness
    }
}

extension GitHubContracts6.Repos.Milestones.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts6.Repos.Milestones.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Milestones.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Milestones.Request.Create.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "open": .open
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .open: "open"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Milestones.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Milestones.Reply.CreateHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Milestones.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts6.Repos.Milestones.Request.Update.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "open": .open
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .open: "open"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Milestones.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case other(Swift.String)
    }
}
