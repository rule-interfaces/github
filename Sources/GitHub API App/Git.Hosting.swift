#if App && Git && HTTPClient
    import Either
    public import Git
    public import Git_Hosting
    public import GitHub_API
    import GitHub_API_Git
    import HTTP_Client_Interface
    import HTTP_Router_Interface
    import Operation_Walk

    extension Git.Hosting {
        public init(_ tokens: GitHub.App.Tokens) {
            self.init(
                repositories: { input throws(Git.Hosting.Failure) in
                    try await Self.repositories(installedOn: input.owner, by: tokens)
                },
                commits: { input throws(Git.Hosting.Failure) in
                    let github: GitHub.API
                    do throws(GitHub.Failure) {
                        github = GitHub.API(over: try await tokens.client(for: .init(input.repository.owner.name)))
                    } catch {
                        throw Git.Hosting.Failure(error)
                    }
                    return try await Git.Hosting(github).commits(in: input.repository, since: input.since, limit: input.limit)
                }
            )
        }

        static func repositories(
            installedOn owner: Git.Hosting.Owner,
            by tokens: GitHub.App.Tokens
        ) async throws(Git.Hosting.Failure) -> [Git.Repository] {
            guard let limit = Operation.Walk.Limit(pages: 1_000, items: 100_000) else { throw .unknown }
            let listed: [Git.Repository]
            do throws(GitHub.Failure) {
                let github = GitHub.Path(GitHub.API(over: try await tokens.client(for: .init(owner.name))))
                do throws(Either<GitHub.Failure, Operation.Walk.Error>) {
                    listed = try await GitHub.API.Page.walk(limit: limit) { page throws(GitHub.Failure) in
                        let reply = try await github.installation.repositories.listReply(perPage: page.size.count, page: page.number)
                        let open = reply.body.repositories.filter { $0.visibility == "public" }
                        return try .init(open.map { Git.Repository(owner: owner, name: $0.name) }, link: reply.headers.link)
                    }
                } catch {
                    guard case .left(let failure) = error else { throw GitHub.Failure.unreadable }
                    throw failure
                }
            } catch {
                throw Git.Hosting.Failure(error)
            }
            return listed
        }
    }
#endif
