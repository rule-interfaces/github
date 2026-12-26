#if App && HTTPClient
    import GitHub_API

    extension GitHub.App.Tokens {
        struct Held: Swift.Hashable {
            let owner: GitHub.API.Owner.Login
            let permissions: [GitHub.App.Permission]
        }
    }
#endif
