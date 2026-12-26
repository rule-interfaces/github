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

extension GitHubContracts4.Repos.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workflows: Workflows.Interface, Sendable {
        public protocol Interface {
            var disable: GitHubContracts4.Repos.Actions.Workflows.Disable { get }
            var enable: GitHubContracts4.Repos.Actions.Workflows.Enable { get }
            var runs: GitHubContracts4.Repos.Actions.Workflows.Runs { get }
            var timing: GitHubContracts4.Repos.Actions.Workflows.Timing { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts4.Repos.Actions.Workflows.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.Workflows.Reply.ListHeaders, GitHubContracts4.Repos.Actions.Workflows.Reply.List>
            func get(owner: Swift.String, repo: Swift.String, workflowId: GitHub.WorkflowIdForm) async throws(GitHub.Failure) -> GitHub.Workflow
            func dispatches(
                owner: Swift.String,
                repo: Swift.String,
                workflowId: GitHub.WorkflowIdForm,
                _ request: GitHubContracts4.Repos.Actions.Workflows.Request.Dispatches
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.WorkflowDispatchResponse?>
        }
    }
}

extension GitHubContracts4.Repos.Actions.Workflows: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Workflows.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/workflows"
        HTTP.Query.form(GitHubContracts4.Repos.Actions.Workflows.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts4.Repos.Actions.Workflows.Reply.ListHeaders>,
                HTTP.Reply.JSON<GitHubContracts4.Repos.Actions.Workflows.Reply.List.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts4.Repos.Actions.Workflows.Reply.ListHeaders.self), HTTP.Reply.JSON(GitHubContracts4.Repos.Actions.Workflows.Reply.List.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts4.Repos.Actions.Workflows.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/workflows"
        HTTP.Segment.form(GitHub.WorkflowIdForm.self)
    }
}

extension GitHubContracts4.Repos.Actions.Workflows.Dispatches: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "actions/workflows"
        HTTP.Segment.form(GitHub.WorkflowIdForm.self)
        "dispatches"
        HTTP.Body.json(GitHubContracts4.Repos.Actions.Workflows.Request.Dispatches.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<GitHub.WorkflowDispatchResponse.Codec>>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(GitHub.WorkflowDispatchResponse.coder))), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts4.Repos.Actions.Workflows {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Workflows.Request {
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

extension GitHubContracts4.Repos.Actions.Workflows.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dispatches: Hashable, Sendable, JSON.Coded {
        public var ref: Swift.String
        public var inputs: JSON?
        public var returnRunDetails: Bool?

        public init(ref: Swift.String, inputs: JSON? = nil, returnRunDetails: Bool? = nil) {
            self.ref = ref
            self.inputs = inputs
            self.returnRunDetails = returnRunDetails
        }
    }
}

extension GitHubContracts4.Repos.Actions.Workflows {
    public enum Reply {}
}

extension GitHubContracts4.Repos.Actions.Workflows.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts4.Repos.Actions.Workflows.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var workflows: [GitHub.Workflow]

        public init(totalCount: Int64, workflows: [GitHub.Workflow]) {
            self.totalCount = totalCount
            self.workflows = workflows
        }
    }
}

extension GitHubContracts4.Repos.Actions.Workflows.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts4.Repos.Actions.Workflows.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
