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

extension GitHubContracts3.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PersonalAccessTokenRequests: PersonalAccessTokenRequests.Interface, Sendable {
        public protocol Interface {
            var repositories: GitHubContracts3.Orgs.PersonalAccessTokenRequests.Repositories { get }
            func list(
                org: Swift.String,
                _ query: GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.PersonalAccessTokenRequests.Reply.ListHeaders, [GitHub.OrganizationProgrammaticAccessGrantRequest]>
            func create(org: Swift.String, _ request: GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.Create) async throws(GitHub.Failure) -> JSON
            func update(org: Swift.String, patRequestId: Int64, _ request: GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.Update) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests: HTTP.Interface {}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "personal-access-token-requests"
        HTTP.Query.form(GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts3.Orgs.PersonalAccessTokenRequests.Reply.ListHeaders>,
                HTTP.Reply.JSON<[GitHub.OrganizationProgrammaticAccessGrantRequest].Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts3.Orgs.PersonalAccessTokenRequests.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.OrganizationProgrammaticAccessGrantRequest].coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "personal-access-token-requests"
        HTTP.Body.json(GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.Create.self)
    }
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "personal-access-token-requests"
        \.patRequestId
        HTTP.Body.json(GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.Update.self)
    }
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests {
    public enum Request {}
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Absent(GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.ListQuery.Sort.createdAt)
        public let sort: GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.ListQuery.Sort
        public var perPage: Int64?
        public var page: Int64?
        public var direction: GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.ListQuery.Direction?
        public var owner: [Swift.String]?
        public var repository: Swift.String?
        public var permission: Swift.String?
        public var lastUsedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastUsedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tokenId: [Swift.String]?

        public init(
            perPage: Int64? = nil,
            page: Int64? = nil,
            direction: GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.ListQuery.Direction? = nil,
            owner: [Swift.String]? = nil,
            repository: Swift.String? = nil,
            permission: Swift.String? = nil,
            lastUsedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUsedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tokenId: [Swift.String]? = nil
        ) {
            self.perPage = perPage
            self.page = page
            self.direction = direction
            self.owner = owner
            self.repository = repository
            self.permission = permission
            self.lastUsedBefore = lastUsedBefore
            self.lastUsedAfter = lastUsedAfter
            self.tokenId = tokenId
            self.sort = .createdAt
        }

        private init(
            sort: GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.ListQuery.Sort,
            perPage: Int64?,
            page: Int64?,
            direction: GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.ListQuery.Direction?,
            owner: [Swift.String]?,
            repository: Swift.String?,
            permission: Swift.String?,
            lastUsedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            lastUsedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            tokenId: [Swift.String]?
        ) {
            self.sort = sort
            self.perPage = perPage
            self.page = page
            self.direction = direction
            self.owner = owner
            self.repository = repository
            self.permission = permission
            self.lastUsedBefore = lastUsedBefore
            self.lastUsedAfter = lastUsedAfter
            self.tokenId = tokenId
        }
    }
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var action: GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.Create.Action
        public var patRequestIds: [Int64]?
        public var reason: Swift.String?

        public init(action: GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.Create.Action, patRequestIds: [Int64]? = nil, reason: Swift.String? = nil) {
            self.action = action
            self.patRequestIds = patRequestIds
            self.reason = reason
        }
    }
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var action: GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.Update.Action
        public var reason: Swift.String?

        public init(action: GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.Update.Action, reason: Swift.String? = nil) {
            self.action = action
            self.reason = reason
        }
    }
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests {
    public enum Reply {}
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
    }
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.Create.Action {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "approve": .approve
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .approve: "approve"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.Create {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approve
        case deny
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.Update.Action {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "approve": .approve
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .approve: "approve"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.Update {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approve
        case deny
        case other(Swift.String)
    }
}
