#if Git
    public import Git_Hosting
    public import GitHub
    import IETF_RFC_3339
    import Time

    extension Git.Commit {
        public init(_ commit: GitHub.Commit) throws(Git.Hosting.Failure) {
            let id: Git.Object.ID
            do throws(Git.Object.ID.Error) {
                id = try Git.Object.ID(commit.sha)
            } catch {
                throw .unknown
            }
            self.init(
                id: id,
                message: commit.message,
                author: Git.Commit.Author(name: commit.author, address: ""),
                time: Time.Instant(commit.committed)
            )
        }
    }
#endif
