public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.API.Workflow.Runs {
    @frozen public struct Part: Sendable {
        public init() {}
    }
}

extension GitHub.API.Workflow.Runs.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = GitHub.API.Workflow.Runs

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<GitHub.API.Workflow.Runs> {
        Coder.Witness(HTTP.Router.Request.self, HTTP.Router.Request.self) {
            GitHub.API.Repository.Slug.Part()
            "actions/workflows"
            GitHub.API.Workflow.Identifier.Part()
            "runs"
            HTTP.Query.Field<GitHub.API.Page.Size>("per_page")
            HTTP.Query.Field<GitHub.API.Page.Number>("page")
        }
        .map(
            to: { parts in
                GitHub.API.Workflow.Runs(
                    repository: parts.first.first.first,
                    workflow: parts.first.first.second,
                    page: parts.second,
                    size: parts.first.second
                )
            },
            from: { runs in Pair(Pair(Pair(runs.repository, runs.workflow), runs.size), runs.page) }
        )
    }
}

extension GitHub.API.Workflow.Runs: GitHub.API.Paged {
    public static var member: String? { "workflow_runs" }

    public func page(_ number: GitHub.API.Page.Number, size: GitHub.API.Page.Size?) -> Self {
        Self(repository: repository, workflow: workflow, page: number, size: size ?? self.size)
    }
}

extension GitHub.API.Workflow.Runs.Part: Swift.Hashable {}
