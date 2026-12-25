#if CLI
    import GitHub_API
    import GitHub_API_CLI
    import Tagged
    import Testing

    @Suite
    struct `GitHub.API.CLI.Owners Tests` {
        static let checkout = "git@github.com:acme/anvil.git"

        static func owners(_ command: [String], remote: String? = checkout) -> GitHub.API.CLI.Owners {
            GitHub.API.CLI.Owners(arguments: command, remote: remote)
        }

        static func one(_ login: String) -> GitHub.API.CLI.Owners { .one(.init(_unchecked: login)) }

        static func several(_ logins: String...) -> GitHub.API.CLI.Owners {
            .several(logins.map { .init(_unchecked: $0) })
        }

        @Test(arguments: [
            ["issue", "view", "7"],
            ["issue", "list", "--state", "open"],
            ["issue", "create", "--title", "t", "--body", "b"],
            ["issue", "comment", "7", "--body", "b"],
            ["issue", "edit", "7", "--add-label", "bug"],
            ["issue", "close", "7", "-c", "done"],
            ["issue", "reopen", "7"],
            ["pr", "view", "feature/roadrunner", "-c"],
            ["pr", "checkout", "globex/patch"],
            ["co", "globex/patch"],
            ["repo", "view", "-w"],
            ["repo", "list"],
            ["repo", "create", "rocket", "--private"],
            ["repo", "clone", "rocket", "globex/dir"],
            ["repo", "fork", "--clone"],
            ["run", "view", "12", "--log-failed"],
            ["run", "ls", "-w", "build.yml"],
            ["workflow", "run", "build.yml", "-f", "owner=globex", "--ref", "release/1"],
            ["release", "upload", "v1", "dist/anvil.zip"],
            ["release", "create", "v1", "--notes", "https://github.com/globex/rocket"],
            ["label", "create", "bug", "-d", "org:globex"],
            ["secret", "list"],
            ["browse", "Sources/anvil.swift"],
        ])
        func `a command that states no owner is about the checkout's`(command: [String]) {
            #expect(Self.owners(command) == Self.one("acme"))
        }

        @Test(arguments: [
            ["issue", "view", "7", "-R", "globex/rocket"],
            ["issue", "list", "--repo", "globex/rocket"],
            ["issue", "create", "--repo=globex/rocket", "--title", "t"],
            ["issue", "comment", "7", "-Rglobex/rocket", "-b", "b"],
            ["issue", "edit", "7", "-R=globex/rocket"],
            ["issue", "-R", "github.com/globex/rocket", "close", "7"],
            ["issue", "reopen", "7", "-R", "https://github.com/globex/rocket.git"],
            ["pr", "merge", "3", "-sdR", "globex/rocket"],
            ["repo", "deploy-key", "list", "-R", "globex/rocket"],
            ["run", "list", "-R", "globex/rocket"],
            ["workflow", "run", "build.yml", "-R", "globex/rocket"],
            ["release", "view", "v1", "-R", "globex/rocket"],
            ["label", "list", "-R", "globex/rocket"],
            ["secret", "list", "-R", "globex/rocket"],
            ["search", "issues", "crash", "--repo", "globex/rocket"],
            ["search", "code", "anvil", "-R", "globex/rocket"],
            ["agent-task", "create", "x", "--follow", "-R", "globex/rocket"],
            ["attestation", "verify", "f", "--deny-self-hosted-runners", "--repo", "globex/rocket"],
            ["repo", "license", "view", "-w", "-R", "globex/rocket"],
            ["at", "verify", "f", "--no-public-good", "-R", "globex/rocket"],
            ["secret", "remove", "NAME", "-u", "-R", "globex/rocket"],
            ["issue", "view", "7", "--a-flag-gh-does-not-have-yet", "--repo=globex/rocket"],
            ["gist", "create", "--a-flag-gh-does-not-have-yet", "-Rglobex/rocket"],
        ])
        func `the repository of -R and --repo decides`(command: [String]) {
            #expect(Self.owners(command) == Self.one("globex"))
        }

        @Test(arguments: [
            ["repo", "view", "globex/rocket"],
            ["repo", "clone", "globex/rocket", "acme/dir", "--", "--depth", "1"],
            ["repo", "clone", "git@github.com:globex/rocket.git"],
            ["repo", "create", "globex/rocket", "--public"],
            ["repo", "fork", "https://github.com/globex/rocket"],
            ["repo", "list", "globex", "--limit", "5"],
            ["issue", "view", "https://github.com/globex/rocket/issues/7"],
            ["issue", "comment", "https://github.com/globex/rocket/issues/7#issuecomment-1", "-b", "b"],
            ["pr", "checks", "https://github.com/globex/rocket/pull/3", "--watch"],
        ])
        func `a repository or an address among the arguments decides`(command: [String]) {
            #expect(Self.owners(command) == Self.one("globex"))
        }

        @Test(arguments: [
            ["api", "repos/globex/rocket/issues"],
            ["api", "-X", "POST", "/orgs/globex/repos", "-f", "name=acme/anvil"],
            ["api", "--paginate", "users/globex/repos?per_page=100"],
            ["api", "https://api.github.com/repos/globex/rocket"],
            ["api", "-H", "Accept: application/json", "--jq", ".[] | \"repos/acme\"", "repos/globex/rocket"],
        ])
        func `the path of gh api names the owner`(command: [String]) {
            #expect(Self.owners(command) == Self.one("globex"))
        }

        @Test
        func `an api path takes {owner} from the checkout, and reads no field`() {
            #expect(Self.owners(["api", "repos/{owner}/{repo}/pulls"]) == Self.one("acme"))
            #expect(Self.owners(["api", "repos/{owner}/{repo}"], remote: nil) == .unstated)
            #expect(Self.owners(["api", "graphql", "-F", "owner=globex", "-f", "query=repo:globex/rocket"]) == Self.one("acme"))
            #expect(Self.owners(["api", "-X", "GET", "search/code", "-f", "q=org:globex"]) == Self.one("acme"))
        }

        @Test(arguments: [
            ["secret", "list", "--org", "globex"],
            ["secret", "list", "-o", "globex"],
            ["project", "list", "--owner", "globex"],
            ["search", "repos", "rocket", "--owner=globex"],
            ["search", "issues", "org:globex", "is:open"],
            ["search", "issues", "user:globex crash \"org:initech\""],
            ["search", "code", "anvil repo:globex/rocket -repo:initech/tnt"],
            ["search", "code", "anvil", "--", "-org:initech", "org:globex"],
        ])
        func `--owner, --org and the qualifiers of a search name the owner`(command: [String]) {
            #expect(Self.owners(command) == Self.one("globex"))
        }

        @Test
        func `the body and title of an issue are not read`() {
            let body = "see globex/rocket, https://github.com/globex/rocket, -R globex/rocket and org:globex"
            #expect(Self.owners(["issue", "create", "--title", "-R", "--body", body]) == Self.one("acme"))
            #expect(Self.owners(["issue", "comment", "7", "-b", "https://github.com/globex/rocket/issues/1"]) == Self.one("acme"))
            #expect(Self.owners(["issue", "edit", "7", "--body", "--repo=globex/rocket"]) == Self.one("acme"))
        }

        @Test
        func `two repositories of two owners are several`() {
            #expect(
                Self.owners(["search", "code", "x", "--repo", "globex/rocket", "--repo", "initech/tnt"])
                    == Self.several("globex", "initech")
            )
            #expect(Self.owners(["search", "issues", "repo:globex/rocket repo:initech/tnt"]) == Self.several("globex", "initech"))
            #expect(
                Self.owners(["search", "repos", "--owner", "globex,initech"]) == Self.several("globex", "initech")
            )
            #expect(Self.owners(["search", "issues", "repo:globex/a", "repo:Globex/b"]) == Self.one("globex"))
        }

        @Test
        func `without a github.com checkout a command that states no owner has none`() {
            #expect(Self.owners(["issue", "list"], remote: nil) == .unstated)
            #expect(Self.owners(["issue", "list"], remote: "https://example.com/acme/anvil") == .unstated)
            #expect(Self.owners(["repo", "view", "example.com/globex/rocket"], remote: nil) == .unstated)
        }
    }
#endif
