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
    public struct OutsideCollaborators: OutsideCollaborators.Interface, Sendable {
        public protocol Interface {
            func list(
                org: Swift.String,
                _ query: GitHubContracts3.Orgs.OutsideCollaborators.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.OutsideCollaborators.Reply.ListHeaders, [GitHub.SimpleUser]>
            func replace(
                org: Swift.String,
                username: Swift.String,
                _ request: GitHubContracts3.Orgs.OutsideCollaborators.Request.Replace
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, JSON?>
            func delete(org: Swift.String, username: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts3.Orgs.OutsideCollaborators: HTTP.Interface {}

extension GitHubContracts3.Orgs.OutsideCollaborators.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "outside_collaborators"
        HTTP.Query.form(GitHubContracts3.Orgs.OutsideCollaborators.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts3.Orgs.OutsideCollaborators.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.SimpleUser].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts3.Orgs.OutsideCollaborators.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.SimpleUser].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts3.Orgs.OutsideCollaborators.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "outside_collaborators"
        \.username
        HTTP.Body.json(GitHubContracts3.Orgs.OutsideCollaborators.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<JSON.Codec>>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(JSON.coder))), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts3.Orgs.OutsideCollaborators.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "outside_collaborators"
        \.username
    }
}

extension GitHubContracts3.Orgs.OutsideCollaborators {
    public enum Request {}
}

extension GitHubContracts3.Orgs.OutsideCollaborators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: GitHubContracts3.Orgs.OutsideCollaborators.Request.ListQuery.Filter?
        public var perPage: Int64?
        public var page: Int64?

        public init(filter: GitHubContracts3.Orgs.OutsideCollaborators.Request.ListQuery.Filter? = nil, perPage: Int64? = nil, page: Int64? = nil) {
            self.filter = filter
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts3.Orgs.OutsideCollaborators.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var async: Bool?

        public init(async: Bool? = nil) {
            self.async = async
        }
    }
}

extension GitHubContracts3.Orgs.OutsideCollaborators {
    public enum Reply {}
}

extension GitHubContracts3.Orgs.OutsideCollaborators.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.OutsideCollaborators.Request.ListQuery.Filter {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts3.Orgs.OutsideCollaborators.Request.ListQuery {
    public enum Filter: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _2FaDisabled = "2fa_disabled"
        case _2FaInsecure = "2fa_insecure"
        case all
    }
}

extension GitHubContracts3.Orgs.OutsideCollaborators.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts3.Orgs.OutsideCollaborators.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
