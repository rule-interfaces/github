#if Git
    public import Git_Hosting
    public import GitHub_API
    import IETF_RFC_3339
    import Time

    extension Git.Commit {
        public init(_ commit: GitHub.Commit) {
            self.init(
                id: commit.sha,
                message: commit.message,
                author: Git.Commit.Author(name: commit.author, address: ""),
                time: Time.Instant(commit.committed)
            )
        }
    }
#endif
