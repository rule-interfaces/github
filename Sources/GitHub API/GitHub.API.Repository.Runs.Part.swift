public import Coder
import Git
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.API.Repository.Runs {
    @frozen public struct Part: Sendable {
        public init() {}
    }
}

extension GitHub.API.Repository.Runs.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = GitHub.API.Repository.Runs

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<GitHub.API.Repository.Runs> {
        Coder.Witness(HTTP.Router.Request.self, HTTP.Router.Request.self) {
            GitHub.API.Repository.Slug.Part()
            "actions/runs"
            HTTP.Query.Field<String>("branch").map(
                to: { text throws(HTTP.Router.Error) -> Git.Branch in
                    guard let branch = Git.Branch(rawValue: text) else { throw .mismatch }
                    return branch
                },
                from: { branch in branch.description }
            )
            HTTP.Query.Field<GitHub.API.Page.Size>("per_page")
            HTTP.Query.Field<GitHub.API.Page.Number>("page")
        }
        .map(
            to: { parts in
                GitHub.API.Repository.Runs(
                    repository: parts.first.first.first,
                    branch: parts.first.first.second,
                    page: parts.second,
                    size: parts.first.second
                )
            },
            from: { runs in Pair(Pair(Pair(runs.repository, runs.branch), runs.size), runs.page) }
        )
    }
}

extension GitHub.API.Repository.Runs: GitHub.API.Paged {
    public static var member: String? { "workflow_runs" }

    public func page(_ number: GitHub.API.Page.Number, size: GitHub.API.Page.Size?) -> Self {
        Self(repository: repository, branch: branch, page: number, size: size ?? self.size)
    }
}

extension GitHub.API.Repository.Runs.Part: Swift.Hashable {}
