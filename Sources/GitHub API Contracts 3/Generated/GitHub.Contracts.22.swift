import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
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

extension GitHubContracts3.Orgs.Properties {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Values: Values.Interface, Sendable {
        public protocol Interface {
            func list(
                org: Swift.String,
                _ query: GitHubContracts3.Orgs.Properties.Values.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.Properties.Values.Reply.ListHeaders, [GitHub.OrgRepoCustomPropertyValues]>
            func update(org: Swift.String, _ request: GitHubContracts3.Orgs.Properties.Values.Request.Update) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts3.Orgs.Properties.Values: HTTP.Interface {}

extension GitHubContracts3.Orgs.Properties.Values.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "properties/values"
        HTTP.Query.form(GitHubContracts3.Orgs.Properties.Values.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts3.Orgs.Properties.Values.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.OrgRepoCustomPropertyValues].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts3.Orgs.Properties.Values.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.OrgRepoCustomPropertyValues].coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts3.Orgs.Properties.Values.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "orgs"
        \.org
        "properties/values"
        HTTP.Body.json(GitHubContracts3.Orgs.Properties.Values.Request.Update.self)
    }
}

extension GitHubContracts3.Orgs.Properties.Values {
    public enum Request {}
}

extension GitHubContracts3.Orgs.Properties.Values.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var repositoryQuery: Swift.String?

        public init(perPage: Int64? = nil, page: Int64? = nil, repositoryQuery: Swift.String? = nil) {
            self.perPage = perPage
            self.page = page
            self.repositoryQuery = repositoryQuery
        }
    }
}

extension GitHubContracts3.Orgs.Properties.Values.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var repositoryNames: [Swift.String]
        public var properties: [GitHub.CustomPropertyValue]

        public init(repositoryNames: [Swift.String], properties: [GitHub.CustomPropertyValue]) {
            self.repositoryNames = repositoryNames
            self.properties = properties
        }
    }
}

extension GitHubContracts3.Orgs.Properties.Values {
    public enum Reply {}
}

extension GitHubContracts3.Orgs.Properties.Values.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.Properties.Values.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts3.Orgs.Properties.Values.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
