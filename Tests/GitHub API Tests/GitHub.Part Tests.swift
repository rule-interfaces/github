import Coder
import Git
import HTTP
import HTTP_Router
import IETF_RFC_3339
import IETF_RFC_9110
import Order
import Tagged
import Testing

@testable import GitHub_API

enum `GitHub.Part Tests` {}

extension `GitHub.Part Tests` {
    @Suite("`GitHub.Part Tests`.Unit")
    struct Unit {
        static func trip<Part: HTTP.Router.`Protocol`<Value>, Value: Equatable>(
            _ part: Part,
            _ value: Value,
            _ reference: String
        ) throws {
            var request = HTTP.Router.Request(method: .get, target: .asterisk)
            try part.serialize(value, into: &request)
            #expect(request.target.reference == reference)
            #expect(try part.parse(&request) == value)
        }

        static let slug = GitHub.API.Repository.Slug(owner: .init("rule-codes"), name: .init("http.router"))

        @Test
        func `Each part reads back the path it prints`() throws {
            try Self.trip(GitHub.API.Repository.Slug.Part(), Self.slug, "/rule-codes/http.router")
            try Self.trip(GitHub.API.Branch.Part(), GitHub.API.Branch.Name("feature/a_b"), "/feature/a_b")
            try Self.trip(GitHub.API.Commit.Part(), GitHub.API.Commit.Reference("heads/main"), "/heads/main")
            try Self.trip(
                GitHub.API.Repository.Path.Part(),
                try #require(GitHub.API.Repository.Path(segments: ["Sources", "a b.swift"])),
                "/Sources/a%20b.swift"
            )
            try Self.trip(GitHub.API.Workflow.Identifier.Part(), try #require(GitHub.API.Workflow.Identifier("ci.yml")), "/ci.yml")
            try Self.trip(
                GitHub.API.Branch.Compare.Part(),
                GitHub.API.Branch.Compare(repository: Self.slug, base: .init("main"), head: .init("feature/x")),
                "/rule-codes/http.router/compare/main...feature/x?per_page=1"
            )
        }

        @Test
        func `Each paged part reads back the path and query it prints`() throws {
            let page = try #require(GitHub.API.Page.Number(rawValue: 2))
            let size = try #require(GitHub.API.Page.Size(rawValue: 30))
            try Self.trip(
                GitHub.API.Branch.Page.Part(),
                GitHub.API.Branch.Page(repository: Self.slug, page: page, size: size),
                "/rule-codes/http.router/branches?per_page=30&page=2"
            )
            try Self.trip(
                GitHub.API.Commit.Page.Part(),
                GitHub.API.Commit.Page(
                    repository: Self.slug,
                    since: try IETF.RFC.`3339`.DateTime("2026-12-15T10:00:00Z"),
                    page: page,
                    size: size
                ),
                "/rule-codes/http.router/commits?per_page=30&page=2&since=2026-12-15T10:00:00Z"
            )
            try Self.trip(
                GitHub.API.Commit.Range.Part(),
                GitHub.API.Commit.Range(repository: Self.slug, base: "a1", head: "claude/fix", page: page, size: size),
                "/rule-codes/http.router/compare/a1...claude/fix?per_page=30&page=2"
            )
            try Self.trip(
                GitHub.API.Issue.Comments.Part(),
                GitHub.API.Issue.Comments(
                    repository: Self.slug,
                    number: .init(7),
                    since: try IETF.RFC.`3339`.DateTime("2026-12-15T10:00:00Z"),
                    page: page,
                    size: size
                ),
                "/rule-codes/http.router/issues/7/comments?per_page=30&page=2&since=2026-12-15T10:00:00Z"
            )
            try Self.trip(
                GitHub.API.Issue.Listing.Part(),
                GitHub.API.Issue.Listing(repository: Self.slug, state: .open, page: page, size: size),
                "/rule-codes/http.router/issues?state=open&per_page=30&page=2"
            )
            try Self.trip(
                GitHub.API.Organization.Repositories.Part(),
                GitHub.API.Organization.Repositories(organization: .init("rule-codes"), type: .sources, page: page, size: size),
                "/orgs/rule-codes/repos?type=sources&per_page=30&page=2"
            )
            try Self.trip(
                GitHub.API.Repository.Stargazers.Part(),
                GitHub.API.Repository.Stargazers(owner: .init("rule-codes"), repository: .init("http.router"), page: page, size: nil),
                "/rule-codes/http.router/stargazers?page=2"
            )
            try Self.trip(
                GitHub.API.Workflow.Run.Jobs.Part(),
                GitHub.API.Workflow.Run.Jobs(repository: Self.slug, run: .init(42), page: page, size: size),
                "/rule-codes/http.router/actions/runs/42/jobs?per_page=30&page=2"
            )
            try Self.trip(
                GitHub.API.Workflow.Runs.Part(),
                GitHub.API.Workflow.Runs(
                    repository: Self.slug,
                    workflow: try #require(GitHub.API.Workflow.Identifier("ci.yml")),
                    page: page,
                    size: size
                ),
                "/rule-codes/http.router/actions/workflows/ci.yml/runs?per_page=30&page=2"
            )
            try Self.trip(
                GitHub.API.Workflow.Page.Part(),
                GitHub.API.Workflow.Page(repository: Self.slug, page: page, size: size),
                "/rule-codes/http.router/actions/workflows?per_page=30&page=2"
            )
            try Self.trip(
                GitHub.API.Repository.Runs.Part(),
                GitHub.API.Repository.Runs(repository: Self.slug, branch: "main", page: page, size: size),
                "/rule-codes/http.router/actions/runs?branch=main&per_page=30&page=2"
            )
            try Self.trip(
                GitHub.API.User.Repositories.Part(),
                GitHub.API.User.Repositories(
                    visibility: .private,
                    affiliation: "owner,collaborator",
                    sort: .fullName,
                    direction: .descending,
                    page: page,
                    before: try IETF.RFC.`3339`.DateTime("2026-12-15T10:00:00Z")
                ),
                "/user/repos?visibility=private&affiliation=owner,collaborator&sort=full_name&direction=desc&page=2&before=2026-12-15T10:00:00Z"
            )
        }

        @Test
        func `A part refuses to print what it could not read back`() {
            var request = HTTP.Router.Request(method: .get, target: .asterisk)
            #expect(throws: HTTP.Router.Error.unprintable) {
                try GitHub.API.Repository.Slug.Part().serialize(
                    GitHub.API.Repository.Slug(owner: .init("rule.codes"), name: .init("x")),
                    into: &request
                )
            }
            #expect(throws: HTTP.Router.Error.unprintable) {
                try GitHub.API.Branch.Part().serialize(GitHub.API.Branch.Name("a//b"), into: &request)
            }
            #expect(throws: HTTP.Router.Error.unprintable) {
                try GitHub.API.User.Repositories.Part().serialize(GitHub.API.User.Repositories(affiliation: "Owner"), into: &request)
            }
        }
    }
}

extension `GitHub.Part Tests`.Unit {
    static func advances<Request: GitHub.API.Paged>(_ first: Request, to second: Request) throws {
        let two = try #require(GitHub.API.Page.Number(rawValue: 2))
        #expect(first.page(two, size: nil) == second)
    }

    @Test
    func `the next page of a request keeps what it asks`() throws {
        let two = try #require(GitHub.API.Page.Number(rawValue: 2))
        let size = try #require(GitHub.API.Page.Size(rawValue: 30))
        let slug = Self.slug
        try Self.advances(
            GitHub.API.Branch.Page(repository: slug, size: size),
            to: GitHub.API.Branch.Page(repository: slug, page: two, size: size)
        )
        try Self.advances(
            GitHub.API.Commit.Page(repository: slug, size: size),
            to: GitHub.API.Commit.Page(repository: slug, page: two, size: size)
        )
        try Self.advances(
            GitHub.API.Commit.Range(repository: slug, base: "a1", head: "b2", size: size),
            to: GitHub.API.Commit.Range(repository: slug, base: "a1", head: "b2", page: two, size: size)
        )
        try Self.advances(
            GitHub.API.Issue.Comments(repository: slug, number: .init(7), size: size),
            to: GitHub.API.Issue.Comments(repository: slug, number: .init(7), page: two, size: size)
        )
        try Self.advances(
            GitHub.API.Issue.Listing(repository: slug, state: .closed, size: size),
            to: GitHub.API.Issue.Listing(repository: slug, state: .closed, page: two, size: size)
        )
        try Self.advances(
            GitHub.API.Organization.Repositories(organization: .init("rule-codes"), type: .all, page: .first, size: size),
            to: GitHub.API.Organization.Repositories(organization: .init("rule-codes"), type: .all, page: two, size: size)
        )
        try Self.advances(
            GitHub.API.Repository.Stargazers(owner: .init("o"), repository: .init("r"), size: size),
            to: GitHub.API.Repository.Stargazers(owner: .init("o"), repository: .init("r"), page: two, size: size)
        )
        try Self.advances(
            GitHub.API.Repository.Runs(repository: slug, branch: "main", size: size),
            to: GitHub.API.Repository.Runs(repository: slug, branch: "main", page: two, size: size)
        )
        try Self.advances(
            GitHub.API.Workflow.Run.Jobs(repository: slug, run: .init(42), size: size),
            to: GitHub.API.Workflow.Run.Jobs(repository: slug, run: .init(42), page: two, size: size)
        )
        try Self.advances(
            GitHub.API.Workflow.Runs(repository: slug, workflow: .file("ci.yml"), size: size),
            to: GitHub.API.Workflow.Runs(repository: slug, workflow: .file("ci.yml"), page: two, size: size)
        )
        try Self.advances(
            GitHub.API.Workflow.Page(repository: slug, size: size),
            to: GitHub.API.Workflow.Page(repository: slug, page: two, size: size)
        )
        try Self.advances(GitHub.API.User.Repositories(), to: GitHub.API.User.Repositories(page: two))
        try Self.advances(
            GitHub.API.Installation.Repositories(size: size),
            to: GitHub.API.Installation.Repositories(page: two, size: size)
        )
        try Self.trip(GitHub.API.Installation.Part(), .init(7), "/7")
        try Self.trip(
            GitHub.API.Installation.Repositories.Part(),
            GitHub.API.Installation.Repositories(page: two, size: size),
            "/installation/repositories?per_page=30&page=2"
        )
    }
}
