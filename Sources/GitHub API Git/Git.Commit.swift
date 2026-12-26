#if Git
    public import Git
    public import GitHub_API
    import IETF_RFC_3339
    import Time

    extension Git.Commit {
        public init(_ commit: GitHub.Commit) throws(GitHub.Failure) {
            guard let committed = commit.commit.committer?.date?.value else { throw .unreadable }
            let id: Git.Object.ID
            do throws(Git.Object.ID.Error) {
                id = try Git.Object.ID(commit.sha)
            } catch {
                throw .unreadable
            }
            self.init(
                id: id,
                message: commit.commit.message,
                author: Git.Commit.Author(name: commit.commit.author?.name ?? "", address: ""),
                time: Time.Instant(committed)
            )
        }
    }
#endif
