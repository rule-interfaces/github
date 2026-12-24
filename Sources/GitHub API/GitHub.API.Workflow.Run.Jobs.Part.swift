public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.API.Workflow.Run.Jobs {
    @frozen public struct Part: Sendable {
        public init() {}
    }
}

extension GitHub.API.Workflow.Run.Jobs.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = GitHub.API.Workflow.Run.Jobs

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<GitHub.API.Workflow.Run.Jobs> {
        Coder.Witness(HTTP.Router.Request.self, HTTP.Router.Request.self) {
            GitHub.API.Repository.Slug.Part()
            "actions/runs"
            HTTP.Segment.Value<UInt64>()
            "jobs"
            HTTP.Query.Field<GitHub.API.Page.Size>("per_page")
            HTTP.Query.Field<GitHub.API.Page.Number>("page")
        }
        .map(
            to: { parts in
                GitHub.API.Workflow.Run.Jobs(
                    repository: parts.first.first.first,
                    run: .init(parts.first.first.second),
                    page: parts.second,
                    size: parts.first.second
                )
            },
            from: { jobs in Pair(Pair(Pair(jobs.repository, jobs.run.underlying), jobs.size), jobs.page) }
        )
    }
}

extension GitHub.API.Workflow.Run.Jobs: GitHub.API.Paged {
    public static var member: String? { "jobs" }

    public func page(_ number: GitHub.API.Page.Number, size: GitHub.API.Page.Size?) -> Self {
        Self(repository: repository, run: run, page: number, size: size ?? self.size)
    }
}

extension GitHub.API.Workflow.Run.Jobs.Part: Swift.Hashable {}
