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
            self.init(
                repositories: { input throws(Git.Hosting.Failure) in
                    try await Self.repositories(of: input.owner, over: github)
                },
                commits: { input throws(Git.Hosting.Failure) in
                    try await Self.commits(in: input.repository, since: input.since, limit: input.limit, over: github)
                }
            )
        }

        static func repositories(of owner: Git.Hosting.Owner, over github: GitHub.API) async throws(Git.Hosting.Failure) -> [Git.Repository] {
            guard let limit = Operation.Walk.Limit(pages: 1_000, items: 100_000) else { throw .unknown }
            let first = GitHub.API.Organization.Repositories(organization: .init(owner.name), type: .all, page: .first, size: .maximum)
            let summaries: [GitHub.API.Repository.Summary]
            do throws(Either<GitHub.API.Failure, Operation.Walk.Error>) {
                summaries = try await GitHub.API.Organizations.Repositories.walk(on: github.organizations, from: first, limit: limit)
            } catch {
                switch error {
                case .left(let failure): throw Git.Hosting.Failure(failure)
                case .right: throw .unknown
                }
            }
            return summaries.map { Git.Repository(owner: owner, name: $0.name.underlying) }
        }

        static func commits(
            in repository: Git.Repository,
            since: Time.Instant?,
            limit: Cardinal,
            over github: GitHub.API
        ) async throws(Git.Hosting.Failure) -> [Git.Commit] {
            let from: IETF.RFC.`3339`.DateTime?
            do throws(IETF.RFC.`3339`.DateTime.Error) {
                from = if let since { try IETF.RFC.`3339`.DateTime(since) } else { nil }
            } catch {
                throw .unknown
            }
            var request: GitHub.API.Commit.Page? = GitHub.API.Commit.Page(
                repository: GitHub.API.Repository.Slug(owner: .init(repository.owner.name), name: .init(repository.name)),
                since: from,
                page: .first,
                size: .maximum
            )
            var commits: [Git.Commit] = []
            var count = Cardinal.zero
            while let page = request, count < limit {
                let list: GitHub.API.List<GitHub.API.Commit.Page, GitHub.API.Commit>
                do throws(GitHub.API.Failure) {
                    list = try await github.repositories.commits(page)
                } catch {
                    throw Git.Hosting.Failure(error)
                }
                for commit in list.items where count < limit {
                    commits.append(Git.Commit(commit))
                    count += .one
                }
                request = list.next(after: page)
            }
            return commits
        }
    }
#endif
