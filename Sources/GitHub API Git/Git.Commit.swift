#if Git
    public import Git
    public import GitHub_API
    import IETF_RFC_3339
    import Time

    extension Git.Commit {
        public init(_ commit: GitHub.API.Commit) {
            self.init(
                id: commit.sha,
                message: commit.message,
                author: Git.Commit.Author(name: commit.author, address: ""),
                time: Time.Instant(commit.committed)
            )
        }
    }
#endif
