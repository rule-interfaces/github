public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.API.Workflow.Page {
    @frozen public struct Part: Sendable {
        public init() {}
    }
}

extension GitHub.API.Workflow.Page.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = GitHub.API.Workflow.Page

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<GitHub.API.Workflow.Page> {
        Coder.Witness(HTTP.Router.Request.self, HTTP.Router.Request.self) {
            GitHub.API.Repository.Slug.Part()
            "actions/workflows"
            HTTP.Query.Field<GitHub.API.Page.Size>("per_page")
            HTTP.Query.Field<GitHub.API.Page.Number>("page")
        }
        .map(
            to: { parts in GitHub.API.Workflow.Page(repository: parts.first.first, page: parts.second, size: parts.first.second) },
            from: { page in Pair(Pair(page.repository, page.size), page.page) }
        )
    }
}

extension GitHub.API.Workflow.Page: GitHub.API.Paged {
    public static var member: String? { "workflows" }

    public func page(_ number: GitHub.API.Page.Number, size: GitHub.API.Page.Size?) -> Self {
        Self(repository: repository, page: number, size: size ?? self.size)
    }
}

extension GitHub.API.Workflow.Page.Part: Swift.Hashable {}
