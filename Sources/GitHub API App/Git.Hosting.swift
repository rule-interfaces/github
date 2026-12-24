#if App && Git && HTTPClient
    import Either
    public import Git
    public import Git_Hosting
    public import GitHub_API
    import GitHub_API_Git
    import HTTP_Client_Interface
    import HTTP_Router_Interface
    import Operation
    import Operation_Walk

    extension Git.Hosting {
        public init(_ tokens: GitHub.API.App.Tokens) {
            self.init(
                repositories: { input throws(Git.Hosting.Failure) in
                    try await Self.repositories(installedOn: input.owner, by: tokens)
                },
                commits: { input throws(Git.Hosting.Failure) in
                    let github: GitHub.API
                    do throws(GitHub.API.Failure) {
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
            by tokens: GitHub.API.App.Tokens
        ) async throws(Git.Hosting.Failure) -> [Git.Repository] {
            guard let limit = Operation.Walk.Limit(pages: 1_000, items: 100_000) else { throw .unknown }
            let summaries: [GitHub.API.Repository.Summary]
            do throws(GitHub.API.Failure) {
                let installations = GitHub.API.Installations(over: try await tokens.client(for: .init(owner.name)))
                do throws(Either<GitHub.API.Failure, Operation.Walk.Error>) {
                    summaries = try await GitHub.API.Installations.Repositories.walk(on: installations, from: .init(), limit: limit)
                } catch {
                    guard case .left(let failure) = error else { throw GitHub.API.Failure.unreadable }
                    throw failure
                }
            } catch {
                throw Git.Hosting.Failure(error)
            }
            return summaries.filter { $0.visibility == .public }.map { Git.Repository(owner: owner, name: $0.name.underlying) }
        }
    }
#endif
