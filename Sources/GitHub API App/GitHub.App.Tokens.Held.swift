#if App && HTTPClient
    import GitHub_API

    extension GitHub.App.Tokens {
        struct Held: Swift.Hashable {
            let owner: GitHub.Owner.Login
            let permissions: [GitHub.Installation.Permission]
        }
    }
#endif
