#if Git
    import Cardinal
    import Either
    public import Git
    public import Git_Hosting
    public import GitHub_API
    import IETF_RFC_3339
    import Operation
    import Operation_Walk
    import Time

    extension Git.Hosting {
        public init(_ github: GitHub.API) {
            let github = GitHub.Path(github)
            self.init(
                repositories: { input throws(Git.Hosting.Failure) in
                    try await Self.repositories(of: input.owner, over: github)
                },
                commits: { input throws(Git.Hosting.Failure) in
                    try await Self.commits(in: input.repository, since: input.since, limit: input.limit, over: github)
                }
            )
        }

        static func repositories(of owner: Git.Hosting.Owner, over github: GitHub.Path) async throws(Git.Hosting.Failure) -> [Git.Repository] {
            guard let limit = Operation.Walk.Limit(pages: 1_000, items: 100_000) else { throw .unknown }
            let listed: [GitHub.MinimalRepository]
            do throws(Either<GitHub.Failure, Operation.Walk.Error>) {
                listed = try await GitHub.API.Page.walk(limit: limit) { page throws(GitHub.Failure) in
                    let reply = try await github.orgs(owner.name).repos.listReply(type: .all, perPage: page.size.count, page: page.number)
                    return try .init(reply.body, link: reply.headers.link)
                }
            } catch {
                switch error {
                case .left(let failure): throw Git.Hosting.Failure(failure)
                case .right: throw .unknown
                }
            }
            return listed.map { Git.Repository(owner: owner, name: $0.name) }
        }

        static func commits(
            in repository: Git.Repository,
            since: Time.Instant?,
            limit: Cardinal,
            over github: GitHub.Path
        ) async throws(Git.Hosting.Failure) -> [Git.Commit] {
            let from: IETF.RFC.`3339`.DateTime?
            do throws(IETF.RFC.`3339`.DateTime.Error) {
                from = if let since { try IETF.RFC.`3339`.DateTime(since) } else { nil }
            } catch {
                throw .unknown
            }
            var next: Int64? = 1
            var commits: [Git.Commit] = []
            var count = Cardinal.zero
            while let number = next, count < limit {
                let page: GitHub.API.Page.Listed<GitHub.Commit>
                do throws(GitHub.Failure) {
                    let reply = try await github.repos(repository.owner.name, repository.name).commits.listReply(
                        since: from.map { .init($0) },
                        perPage: GitHub.API.Page.Size.maximum.count,
                        page: number
                    )
                    page = try .init(reply.body, link: reply.headers.link)
                    for commit in page.elements where count < limit {
                        commits.append(try Git.Commit(commit))
                        count += .one
                    }
                } catch {
                    throw Git.Hosting.Failure(error)
                }
                next = page.next
            }
            return commits
        }
    }
#endif
