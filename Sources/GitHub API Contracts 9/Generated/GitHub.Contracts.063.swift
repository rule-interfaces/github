public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import GitHub
public import GitHub_Types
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

extension GitHubContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issues: Issues.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GitHubContracts9.Issues.Request.ListQuery) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Issues.Reply.ListHeaders, [GitHub.Issue]>
        }
    }
}

extension GitHubContracts9.Issues: HTTP.Interface {}

extension GitHubContracts9.Issues.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "issues"
        HTTP.Query.form(GitHubContracts9.Issues.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts9.Issues.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.Issue].Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts9.Issues.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.Issue].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts9.Issues {
    public enum Request {}
}

extension GitHubContracts9.Issues.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: GitHubContracts9.Issues.Request.ListQuery.Filter?
        public var state: GitHubContracts9.Issues.Request.ListQuery.State?
        public var labels: Swift.String?
        public var sort: GitHubContracts9.Issues.Request.ListQuery.Sort?
        public var direction: GitHubContracts9.Issues.Request.ListQuery.Direction?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var collab: Bool?
        public var orgs: Bool?
        public var owned: Bool?
        public var pulls: Bool?
        public var perPage: Int64?
        public var page: Int64?

        public init(
            filter: GitHubContracts9.Issues.Request.ListQuery.Filter? = nil,
            state: GitHubContracts9.Issues.Request.ListQuery.State? = nil,
            labels: Swift.String? = nil,
            sort: GitHubContracts9.Issues.Request.ListQuery.Sort? = nil,
            direction: GitHubContracts9.Issues.Request.ListQuery.Direction? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            collab: Bool? = nil,
            orgs: Bool? = nil,
            owned: Bool? = nil,
            pulls: Bool? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil
        ) {
            self.filter = filter
            self.state = state
            self.labels = labels
            self.sort = sort
            self.direction = direction
            self.since = since
            self.collab = collab
            self.orgs = orgs
            self.owned = owned
            self.pulls = pulls
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts9.Issues {
    public enum Reply {}
}

extension GitHubContracts9.Issues.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts9.Issues.Request.ListQuery.Filter {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts9.Issues.Request.ListQuery.State {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts9.Issues.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts9.Issues.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts9.Issues.Request.ListQuery {
    public enum Filter: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case assigned
        case created
        case mentioned
        case subscribed
        case repos
        case all
    }
}

extension GitHubContracts9.Issues.Request.ListQuery {
    public enum State: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case closed
        case all
    }
}

extension GitHubContracts9.Issues.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
        case comments
    }
}

extension GitHubContracts9.Issues.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts9.Issues.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts9.Issues.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
