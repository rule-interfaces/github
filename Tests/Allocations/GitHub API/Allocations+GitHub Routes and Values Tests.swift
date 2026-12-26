#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API
    import HTTP
    import HTTP_Router
    import IETF_RFC_3986
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `GitHub routes counted by hand`() {
            Self.record("GitHub.API.OAuth.API.Exchange.route", expected: 11) { Benchmark.consume(GitHub.API.OAuth.API.Exchange.route) }
            Self.record("GitHub.GraphQL.Add.route", expected: 2) { Benchmark.consume(GitHub.GraphQL.Add.route) }
            Self.record("GitHub.API.Webhook.Deliver.route", expected: 12) { Benchmark.consume(GitHub.API.Webhook.Deliver.route) }
        }

        @Test
        func `GitHub JSON values counted by hand`() {
            let exchange = GitHub.API.OAuth.Exchange(client: "a", secret: "a", code: "a")
            Self.record("GitHub.API.OAuth.Exchange.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(exchange, by: GitHub.API.OAuth.Exchange.coder)) }
            let token = GitHub.API.OAuth.Token(value: "a", type: "a", scope: "a")
            Self.record("GitHub.API.OAuth.Token.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(token, by: GitHub.API.OAuth.Token.coder)) }
            let addition = GitHub.GraphQL.Project.Addition(project: "a", content: "a")
            Self.record("GitHub.GraphQL.Project.Addition.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(addition, by: GitHub.GraphQL.Project.Addition.coder)) }
            let item = GitHub.GraphQL.Project.Item(id: "a")
            Self.record("GitHub.GraphQL.Project.Item.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(item, by: GitHub.GraphQL.Project.Item.coder)) }
        }

        @Test
        func `GitHub routes that hold their literal path parts`() {
            Self.record("GitHub.GraphQL.Repositories.route", expected: 2) { Benchmark.consume(GitHub.GraphQL.Repositories.route) }
            Self.record("GitHub.GraphQL.Authors.route", expected: 2) { Benchmark.consume(GitHub.GraphQL.Authors.route) }
        }

        @Test
        func `GitHub JSON shapes, which hold their members`() {
            Self.record("GitHub.GraphQL.Commit.Author.Coder.shape", expected: 7) { Benchmark.consume(GitHub.GraphQL.Commit.Author.Coder().shape) }
            Self.record("GitHub.GraphQL.Commit.Authors.Answer.Coder.shape", expected: 19) { Benchmark.consume(GitHub.GraphQL.Commit.Authors.Answer.Coder().shape) }
            Self.record("GitHub.GraphQL.Commit.Authors.Coder.shape", expected: 5) { Benchmark.consume(GitHub.GraphQL.Commit.Authors.Coder().shape) }
            Self.record("GitHub.GraphQL.Commit.Authorship.Coder.shape", expected: 12) { Benchmark.consume(GitHub.GraphQL.Commit.Authorship.Coder().shape) }
            Self.record("GitHub.API.OAuth.Exchange.Coder.shape", expected: 4) { Benchmark.consume(GitHub.API.OAuth.Exchange.Coder().shape) }
            Self.record("GitHub.API.OAuth.Token.Coder.shape", expected: 3) { Benchmark.consume(GitHub.API.OAuth.Token.Coder().shape) }
            Self.record("GitHub.GraphQL.Owner.Repositories.Coder.shape", expected: 6) { Benchmark.consume(GitHub.GraphQL.Owner.Repositories.Coder().shape) }
            Self.record("GitHub.GraphQL.Owner.Repositories.Page.Coder.shape", expected: 18) { Benchmark.consume(GitHub.GraphQL.Owner.Repositories.Page.Coder().shape) }
            Self.record("GitHub.GraphQL.Project.Addition.Coder.shape", expected: 4) { Benchmark.consume(GitHub.GraphQL.Project.Addition.Coder().shape) }
            Self.record("GitHub.GraphQL.Project.Item.Coder.shape", expected: 8) { Benchmark.consume(GitHub.GraphQL.Project.Item.Coder().shape) }
            Self.record("GitHub.GraphQL.Account.Coder.shape", expected: 2) { Benchmark.consume(GitHub.GraphQL.Account.Coder().shape) }
        }

        @Test
        func `GitHub values that hold what they are built from`() {
            Self.record("GitHub.API.Repository.Slug.coder", expected: 1) { Benchmark.consume(GitHub.API.Repository.Slug.coder) }
            let redirect = IETF.RFC.`3986`.URI(unchecked: "https://example.com/callback")
            let authorization = GitHub.API.OAuth.Authorization(client: "a", redirect: redirect, scopes: ["repo", "read:org"], state: "a")
            Self.record("GitHub.API.OAuth.Authorization.address", expected: 10) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try authorization.address)
                } catch {}
            }
            Self.record("GitHub.API.Workflow.Run.Log.Failure.init(log:)", expected: 5) {
                Benchmark.consume(GitHub.API.Workflow.Run.Log.Failure(log: "Compiling\na.swift:1: error: cannot find x in scope\n"))
            }
        }
    }
#endif
