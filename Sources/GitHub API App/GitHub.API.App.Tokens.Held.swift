#if App && HTTPClient
    import GitHub_API

    extension GitHub.API.App.Tokens {
        struct Held: Swift.Hashable {
            let owner: GitHub.API.Owner.Login
            let permissions: [GitHub.API.Installation.Permission]
        }
    }
#endif
