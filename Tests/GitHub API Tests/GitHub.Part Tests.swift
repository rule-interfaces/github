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

        static let slug = GitHub.Repository.Slug(owner: .init("rule-codes"), name: .init("http.router"))

        @Test
        func `Each part reads back the path it prints`() throws {
            try Self.trip(GitHub.Repository.Slug.Part(), Self.slug, "/rule-codes/http.router")
            try Self.trip(GitHub.Branch.Part(), GitHub.Branch.Name("feature/a_b"), "/feature/a_b")
            try Self.trip(GitHub.Commit.Part(), GitHub.Commit.Reference("heads/main"), "/heads/main")
            try Self.trip(
                GitHub.Repository.Path.Part(),
                try #require(GitHub.Repository.Path(segments: ["Sources", "a b.swift"])),
                "/Sources/a%20b.swift"
            )
            try Self.trip(GitHub.Workflow.Identifier.Part(), try #require(GitHub.Workflow.Identifier("ci.yml")), "/ci.yml")
            try Self.trip(
                GitHub.Branch.Compare.Part(),
                GitHub.Branch.Compare(repository: Self.slug, base: .init("main"), head: .init("feature/x")),
                "/rule-codes/http.router/compare/main...feature/x?per_page=1"
            )
        }

        @Test
        func `Each paged part reads back the path and query it prints`() throws {
            let page = try #require(GitHub.Page.Number(rawValue: 2))
            let size = try #require(GitHub.Page.Size(rawValue: 30))
            try Self.trip(
                GitHub.Branch.Page.Part(),
                GitHub.Branch.Page(repository: Self.slug, page: page, size: size),
                "/rule-codes/http.router/branches?per_page=30&page=2"
            )
            try Self.trip(
                GitHub.Commit.Page.Part(),
                GitHub.Commit.Page(
                    repository: Self.slug,
                    since: try IETF.RFC.`3339`.DateTime("2026-12-15T10:00:00Z"),
                    page: page,
                    size: size
                ),
                "/rule-codes/http.router/commits?per_page=30&page=2&since=2026-12-15T10:00:00Z"
            )
            try Self.trip(
                GitHub.Commit.Range.Part(),
                GitHub.Commit.Range(repository: Self.slug, base: "a1", head: "claude/fix", page: page, size: size),
                "/rule-codes/http.router/compare/a1...claude/fix?per_page=30&page=2"
            )
            try Self.trip(
                GitHub.Issue.Comments.Part(),
                GitHub.Issue.Comments(
                    repository: Self.slug,
                    number: .init(7),
                    since: try IETF.RFC.`3339`.DateTime("2026-12-15T10:00:00Z"),
                    page: page,
                    size: size
                ),
                "/rule-codes/http.router/issues/7/comments?per_page=30&page=2&since=2026-12-15T10:00:00Z"
            )
            try Self.trip(
                GitHub.Issue.Listing.Part(),
                GitHub.Issue.Listing(repository: Self.slug, state: .open, page: page, size: size),
                "/rule-codes/http.router/issues?state=open&per_page=30&page=2"
            )
            try Self.trip(
                GitHub.Organization.Repositories.Part(),
                GitHub.Organization.Repositories(organization: .init("rule-codes"), type: .sources, page: page, size: size),
                "/orgs/rule-codes/repos?type=sources&per_page=30&page=2"
            )
            try Self.trip(
                GitHub.Repository.Stargazers.Part(),
                GitHub.Repository.Stargazers(owner: .init("rule-codes"), repository: .init("http.router"), page: page, size: nil),
                "/rule-codes/http.router/stargazers?page=2"
            )
            try Self.trip(
                GitHub.Workflow.Run.Jobs.Part(),
                GitHub.Workflow.Run.Jobs(repository: Self.slug, run: .init(42), page: page, size: size),
                "/rule-codes/http.router/actions/runs/42/jobs?per_page=30&page=2"
            )
            try Self.trip(
                GitHub.Workflow.Runs.Part(),
                GitHub.Workflow.Runs(
                    repository: Self.slug,
                    workflow: try #require(GitHub.Workflow.Identifier("ci.yml")),
                    page: page,
                    size: size
                ),
                "/rule-codes/http.router/actions/workflows/ci.yml/runs?per_page=30&page=2"
            )
            try Self.trip(
                GitHub.Workflow.Page.Part(),
                GitHub.Workflow.Page(repository: Self.slug, page: page, size: size),
                "/rule-codes/http.router/actions/workflows?per_page=30&page=2"
            )
            try Self.trip(
                GitHub.Repository.Runs.Part(),
                GitHub.Repository.Runs(repository: Self.slug, branch: "main", page: page, size: size),
                "/rule-codes/http.router/actions/runs?branch=main&per_page=30&page=2"
            )
            try Self.trip(
                GitHub.User.Repositories.Part(),
                GitHub.User.Repositories(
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
                try GitHub.Repository.Slug.Part().serialize(
                    GitHub.Repository.Slug(owner: .init("rule.codes"), name: .init("x")),
                    into: &request
                )
            }
            #expect(throws: HTTP.Router.Error.unprintable) {
                try GitHub.Branch.Part().serialize(GitHub.Branch.Name("a//b"), into: &request)
            }
            #expect(throws: HTTP.Router.Error.unprintable) {
                try GitHub.User.Repositories.Part().serialize(GitHub.User.Repositories(affiliation: "Owner"), into: &request)
            }
        }
    }
}

extension `GitHub.Part Tests`.Unit {
    static func advances<Request: GitHub.Paged>(_ first: Request, to second: Request) throws {
        let two = try #require(GitHub.Page.Number(rawValue: 2))
        #expect(first.page(two, size: nil) == second)
    }

    @Test
    func `the next page of a request keeps what it asks`() throws {
        let two = try #require(GitHub.Page.Number(rawValue: 2))
        let size = try #require(GitHub.Page.Size(rawValue: 30))
        let slug = Self.slug
        try Self.advances(
            GitHub.Branch.Page(repository: slug, size: size),
            to: GitHub.Branch.Page(repository: slug, page: two, size: size)
        )
        try Self.advances(
            GitHub.Commit.Page(repository: slug, size: size),
            to: GitHub.Commit.Page(repository: slug, page: two, size: size)
        )
        try Self.advances(
            GitHub.Commit.Range(repository: slug, base: "a1", head: "b2", size: size),
            to: GitHub.Commit.Range(repository: slug, base: "a1", head: "b2", page: two, size: size)
        )
        try Self.advances(
            GitHub.Issue.Comments(repository: slug, number: .init(7), size: size),
            to: GitHub.Issue.Comments(repository: slug, number: .init(7), page: two, size: size)
        )
        try Self.advances(
            GitHub.Issue.Listing(repository: slug, state: .closed, size: size),
            to: GitHub.Issue.Listing(repository: slug, state: .closed, page: two, size: size)
        )
        try Self.advances(
            GitHub.Organization.Repositories(organization: .init("rule-codes"), type: .all, page: .first, size: size),
            to: GitHub.Organization.Repositories(organization: .init("rule-codes"), type: .all, page: two, size: size)
        )
        try Self.advances(
            GitHub.Repository.Stargazers(owner: .init("o"), repository: .init("r"), size: size),
            to: GitHub.Repository.Stargazers(owner: .init("o"), repository: .init("r"), page: two, size: size)
        )
        try Self.advances(
            GitHub.Repository.Runs(repository: slug, branch: "main", size: size),
            to: GitHub.Repository.Runs(repository: slug, branch: "main", page: two, size: size)
        )
        try Self.advances(
            GitHub.Workflow.Run.Jobs(repository: slug, run: .init(42), size: size),
            to: GitHub.Workflow.Run.Jobs(repository: slug, run: .init(42), page: two, size: size)
        )
        try Self.advances(
            GitHub.Workflow.Runs(repository: slug, workflow: .file("ci.yml"), size: size),
            to: GitHub.Workflow.Runs(repository: slug, workflow: .file("ci.yml"), page: two, size: size)
        )
        try Self.advances(
            GitHub.Workflow.Page(repository: slug, size: size),
            to: GitHub.Workflow.Page(repository: slug, page: two, size: size)
        )
        try Self.advances(GitHub.User.Repositories(), to: GitHub.User.Repositories(page: two))
        try Self.advances(
            GitHub.Installation.Repositories(size: size),
            to: GitHub.Installation.Repositories(page: two, size: size)
        )
        try Self.trip(GitHub.Installation.Part(), .init(7), "/7")
        try Self.trip(
            GitHub.Installation.Repositories.Part(),
            GitHub.Installation.Repositories(page: two, size: size),
            "/installation/repositories?per_page=30&page=2"
        )
    }
}
