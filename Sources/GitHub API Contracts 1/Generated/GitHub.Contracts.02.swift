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

extension GitHubContracts1.Orgs.Actions.Cache {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UsageByRepository: UsageByRepository.Interface, Sendable {
        public protocol Interface {
            func list(
                org: Swift.String,
                _ query: GitHubContracts1.Orgs.Actions.Cache.UsageByRepository.Request.ListQuery
            ) async throws(GitHub.Failure)
                -> HTTP.Reply.Message<GitHubContracts1.Orgs.Actions.Cache.UsageByRepository.Reply.ListHeaders, GitHubContracts1.Orgs.Actions.Cache.UsageByRepository.Reply.List>
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Cache.UsageByRepository: HTTP.Interface {}

extension GitHubContracts1.Orgs.Actions.Cache.UsageByRepository.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/cache/usage-by-repository"
        HTTP.Query.form(GitHubContracts1.Orgs.Actions.Cache.UsageByRepository.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts1.Orgs.Actions.Cache.UsageByRepository.Reply.ListHeaders>,
                HTTP.Reply.JSON<GitHubContracts1.Orgs.Actions.Cache.UsageByRepository.Reply.List.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(GitHubContracts1.Orgs.Actions.Cache.UsageByRepository.Reply.ListHeaders.self),
                HTTP.Reply.JSON(GitHubContracts1.Orgs.Actions.Cache.UsageByRepository.Reply.List.coder)
            ),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts1.Orgs.Actions.Cache.UsageByRepository {
    public enum Request {}
}

extension GitHubContracts1.Orgs.Actions.Cache.UsageByRepository.Request {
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

extension GitHubContracts1.Orgs.Actions.Cache.UsageByRepository {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.Actions.Cache.UsageByRepository.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Cache.UsageByRepository.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var repositoryCacheUsages: [GitHub.ActionsCacheUsageByRepository]

        public init(totalCount: Int64, repositoryCacheUsages: [GitHub.ActionsCacheUsageByRepository]) {
            self.totalCount = totalCount
            self.repositoryCacheUsages = repositoryCacheUsages
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Cache.UsageByRepository.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts1.Orgs.Actions.Cache.UsageByRepository.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
