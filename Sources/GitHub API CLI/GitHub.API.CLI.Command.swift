#if CLI
    internal import GitHub_API
    internal import Tagged

    extension GitHub.API.CLI {
        struct Command {
            private(set) var path: [Swift.String] = []
            private(set) var operands: [Swift.String] = []
            private var flags: [(name: Swift.String, value: Swift.String)] = []

            init(_ arguments: [Swift.String]) {
                var rest = arguments[...]
                while let argument = rest.popFirst() {
                    if argument == "--" {
                        if path.first == "search" { operands += rest }
                        break
                    }
                    if argument.hasPrefix("--") {
                        read(long: argument, then: &rest)
                    } else if argument.hasPrefix("-"), argument.count > 1 {
                        if path.first == "search", argument.contains(":") { continue }
                        read(short: argument, then: &rest)
                    } else {
                        read(word: argument)
                    }
                }
            }
        }
    }

    extension GitHub.API.CLI.Command {
        private mutating func read(long argument: Swift.String, then rest: inout ArraySlice<Swift.String>) {
            if let equals = argument.firstIndex(of: "=") {
                flags.append((Swift.String(argument[..<equals]), Swift.String(argument[argument.index(after: equals)...])))
            } else if !switches.contains(argument), let value = Self.value(of: argument, from: &rest) {
                flags.append((argument, value))
            }
        }

        private mutating func read(short argument: Swift.String, then rest: inout ArraySlice<Swift.String>) {
            var letters = argument.dropFirst()
            while let letter = letters.popFirst() {
                let name = "-\(letter)"
                if switches.contains(name) { continue }
                if letters.first == "=" { letters = letters.dropFirst() }
                if !letters.isEmpty {
                    flags.append((name, Swift.String(letters)))
                } else if let value = Self.value(of: name, from: &rest) {
                    flags.append((name, value))
                }
                return
            }
        }

        private static func value(of flag: Swift.String, from rest: inout ArraySlice<Swift.String>) -> Swift.String? {
            guard let next = rest.first, valued.contains(flag) || !namesRepository(next) else { return nil }
            return rest.popFirst()
        }

        private static func namesRepository(_ argument: Swift.String) -> Swift.Bool {
            if argument == "--repo" || argument.hasPrefix("--repo=") { return true }
            return argument.hasPrefix("-R") && !argument.contains(where: \.isWhitespace)
        }

        private mutating func read(word: Swift.String) {
            switch path.count {
            case 0 where word == "co":
                path = ["pr", "checkout"]

            case 0:
                switch word {
                case "agent", "agents", "agent-tasks": path = ["agent-task"]
                case "at": path = ["attestation"]
                case "cs": path = ["codespace"]
                case "ext", "extensions": path = ["extension"]
                case "rs": path = ["ruleset"]
                default: path = [word]
                }

            case 1 where !["accessibility", "api", "browse", "copilot", "status"].contains(path[0]):
                switch word {
                case "ls": path.append("list")
                case "new": path.append("create")
                case "remove" where ["secret", "variable"].contains(path[0]): path.append("delete")
                default: path.append(word)
                }

            default:
                operands.append(word)
            }
        }

        private var switches: Swift.Set<Swift.String> {
            let own: Swift.String
            switch path.joined(separator: " ") {
            case "accessibility", "agent-task list", "codespace list", "extension search", "issue list", "label list", "project view", "release view", "repo license", "repo view", "search code":
                own = "-w --web"

            case "agent-task create": own = "--follow"
            case "agent-task view": own = "--follow --log -w --web"
            case "alias delete": own = "--all"
            case "alias import", "release upload": own = "--clobber"
            case "alias set": own = "--clobber -s --shell"
            case "api": own = "-i --include --paginate --silent --slurp --verbose"
            case "attestation trusted-root": own = "--verify-only"
            case "attestation verify": own = "--bundle-from-oci --deny-self-hosted-runners --no-public-good"
            case "auth login": own = "-c --clipboard --insecure-storage --skip-ssh-key -w --web --with-token"
            case "auth refresh": own = "-c --clipboard --insecure-storage --reset-scopes"
            case "auth status": own = "-a --active --show-token -t"

            case "browse":
                own = "-a --actions --blame -n --no-browser -p --projects -r --releases -s --settings -w --wiki"

            case "cache delete", "run list", "workflow list": own = "-a --all"
            case "codespace code": own = "--insiders -w --web"
            case "codespace cp": own = "-e --expand -r --recursive"
            case "codespace create": own = "--default-permissions -s --status -w --web"
            case "codespace delete": own = "--all -f --force"
            case "codespace logs": own = "-f --follow"
            case "codespace rebuild": own = "--full"
            case "codespace ssh": own = "--config -d --debug"
            case "copilot": own = "--remove"
            case "extension browse": own = "--debug -s --single-column"
            case "extension install", "repo sync", "run cancel": own = "--force"
            case "extension upgrade": own = "--all --dry-run --force"
            case "gist create": own = "-p --public -w --web"
            case "gist delete", "issue delete", "label delete", "repo delete": own = "--yes"
            case "gist list": own = "--include-content --public --secret"
            case "gist view": own = "--files -r --raw -w --web"

            case "gpg-key delete", "release delete-asset", "repo archive", "repo rename", "repo unarchive", "ssh-key delete":
                own = "-y --yes"

            case "issue comment", "pr comment":
                own = "--create-if-none --delete-last -e --edit-last --editor -w --web --yes"

            case "issue create": own = "-e --editor -w --web"
            case "issue develop": own = "-c --checkout -l --list"
            case "issue edit", "pr edit": own = "--remove-milestone"
            case "issue view", "pr view": own = "-c --comments -w --web"
            case "label clone", "label create": own = "-f --force"
            case "pr checkout": own = "--detach -f --force --recurse-submodules"
            case "pr checks": own = "--fail-fast --required -w --watch --web"
            case "pr close": own = "-d --delete-branch"

            case "pr create":
                own = "-d --draft --dry-run -e --editor -f --fill --fill-first --fill-verbose --no-maintainer-edit -w --web"

            case "pr diff": own = "--name-only --patch -w --web"
            case "pr list": own = "-d --draft -w --web"
            case "pr merge": own = "--admin --auto -d --delete-branch --disable-auto -m --merge -r --rebase -s --squash"
            case "pr ready", "project close", "project item-archive", "project mark-template": own = "--undo"
            case "pr revert": own = "-d --draft"
            case "pr review": own = "-a --approve -c --comment -r --request-changes"
            case "pr status": own = "-c --conflict-status"
            case "pr update-branch": own = "--rebase"
            case "project copy": own = "--drafts"
            case "project item-edit": own = "--clear"
            case "project list": own = "--closed -w --web"

            case "release create":
                own = "-d --draft --fail-on-no-commits --generate-notes --latest --notes-from-tag -p --prerelease --verify-tag"

            case "release delete": own = "--cleanup-tag -y --yes"
            case "release download": own = "--clobber --skip-existing"
            case "release edit": own = "--draft --latest --prerelease --verify-tag"
            case "release list": own = "--exclude-drafts --exclude-pre-releases"
            case "repo autolink": own = "-n --numeric -w --web --yes"
            case "repo clone": own = "--no-upstream"

            case "repo create":
                own = "--add-readme -c --clone --disable-issues --disable-wiki --include-all-branches --internal --private --public --push"

            case "repo deploy-key": own = "--allow-write -w"

            case "repo edit":
                own =
                    "--accept-visibility-change-consequences --allow-forking --allow-update-branch --delete-branch-on-merge --enable-advanced-security --enable-auto-merge --enable-discussions --enable-issues --enable-merge-commit --enable-projects --enable-rebase-merge --enable-secret-scanning --enable-secret-scanning-push-protection --enable-squash-merge --enable-wiki --template"

            case "repo fork": own = "--clone --default-branch-only --remote"
            case "repo list": own = "--archived --fork --no-archived --source"
            case "repo set-default": own = "-u --unset -v --view"
            case "ruleset check": own = "--default -w --web"
            case "ruleset list", "ruleset view": own = "-p --parents -w --web"
            case "run rerun": own = "-d --debug --failed"
            case "run view": own = "--exit-status --log --log-failed -v --verbose -w --web"
            case "run watch": own = "--compact --exit-status"
            case "search commits": own = "--merge -w --web"

            case "search issues":
                own = "--archived --include-prs --locked --no-assignee --no-label --no-milestone --no-project -w --web"

            case "search prs":
                own = "--archived --draft --locked --merged --no-assignee --no-label --no-milestone --no-project -w --web"

            case "search repos": own = "--archived -w --web"
            case "secret delete", "secret list": own = "-u --user"
            case "secret set": own = "--no-repos-selected --no-store -u --user"
            case "workflow run": own = "--json"
            case "workflow view": own = "-w --web -y --yaml"
            default: own = ""
            }
            return Swift.Set(own.split(separator: " ").map { Swift.String($0) } + ["--help"])
        }
    }

    extension GitHub.API.CLI.Command {
        private static let valued: Swift.Set<Swift.String> = Swift.Set(
            """
                -A -B -D -F -H -L -O -R -S -T -X -a --add --add-assignee --add-label --add-project
                --add-reviewer --add-topic --app --archive --assignee --attempt --author --author-date
                --author-email --author-name -b --base --body --body-file --branch --branch-repo --bundle -c
                --cache --cert-identity --cert-identity-regex --cert-oidc-issuer --checks --closed --codespace
                --color --comment --commenter --comments --commit --committer --committer-date
                --committer-email --committer-name --created --custom-agent --custom-trusted-root -d
                --data-type --date --days --debug-file --default-branch --desc --description
                --devcontainer-path --digest-alg --dir --discussion-category --display-name --duplicate-of -e
                --env --env-file --event --exclude --extension -f --field --field-id --filename --filter
                --followers --force --fork-name --forks --format --from-file -g --git-protocol --gitignore
                --good-first-issues -h --hash --head --header --help-wanted-issues --homepage --host
                --hostname -i --id --idle-timeout --include-forks --input --interactions --interval --involves
                --iteration-id -j --job --jq --json -k --key -l --label --language --license --limit
                --location -m --machine --match --match-head-commit --mention --mentions --merged-at --method
                --milestone -n --name --notes --notes-file --notes-start-tag --number --number-topics -o
                --order --org --output --owner -p --parent --pattern --pin --precompiled --predicate-type
                --preview --profile --project --project-id -q --query -r --raw-field --reactions --readme
                --reason --recover --ref --remote --remote-name --remove --remove-assignee --remove-label
                --remove-project --remove-reviewer --remove-scopes --remove-topic --repo --repo-owner --repos
                --retention-period --review --review-requested --reviewed-by --reviewer -s --scopes --search
                --server-port --shell --signer-digest --signer-repo --signer-workflow
                --single-select-option-id --single-select-options --size --sort --source --source-digest
                --source-owner --source-ref --squash-merge-commit-message --stars --state --status --subject
                --succeed-on-no-caches -t --tag --target --target-owner --team --team-mentions --template
                --text --title --topic --tree --tuf-root --tuf-url --type -u --updated --upstream-remote-name
                --url --user -v --visibility -w --workflow
            """
            .split(whereSeparator: \.isWhitespace).map { Swift.String($0) }
        )
    }

    extension GitHub.API.CLI.Command {
        private func values(_ names: Swift.String...) -> [Swift.String] {
            flags.filter { names.contains($0.name) }.map(\.value)
        }

        private static func list(_ value: Swift.String) -> [Swift.String] {
            value.split(separator: ",").map { Swift.String($0) }
        }

        var flagged: [Swift.String] {
            values("-R", "--repo").flatMap(Self.list).compactMap(Self.repository)
        }

        var repositories: [Swift.String] {
            switch path.joined(separator: " ") {
            case "repo list":
                return operands.prefix(1).compactMap { Self.login(Swift.Substring($0)) }

            case "repo view", "repo clone", "repo fork", "repo create", "repo delete", "repo edit", "repo archive",
                "repo unarchive", "repo sync", "repo set-default", "label clone", "extension install":
                return operands.prefix(1).compactMap(Self.repository)

            case "issue transfer":
                return operands.compactMap(Self.repository)

            case "api": return []

            default:
                if path.first == "search" { return [] }
                return operands.compactMap(Self.address)
            }
        }

        func path(checkout: Swift.String?) -> [Swift.String] {
            guard path.first == "api", let endpoint = operands.first else { return [] }
            if endpoint.contains("://") { return Self.address(endpoint).map { [$0] } ?? [] }
            let segments = endpoint.prefix { $0 != "?" }.split(separator: "/")
            return Self.endpoint(segments[...], checkout: checkout).map { [$0] } ?? []
        }

        var named: [Swift.String] {
            var owners = values("--owner", "--org").flatMap(Self.list)
            if ["secret", "variable"].contains(path.first) { owners += values("-o").flatMap(Self.list) }
            var logins = owners.compactMap { Self.login(Swift.Substring($0)) }
            if path.first == "search" { logins += operands.flatMap(Self.qualified) }
            return logins
        }

        private static func qualified(_ query: Swift.String) -> [Swift.String] {
            let unquoted = query.split(separator: "\"", omittingEmptySubsequences: false)
                .enumerated().filter { $0.offset.isMultiple(of: 2) }.map { $0.element }
            return unquoted.flatMap { $0.split(whereSeparator: \.isWhitespace) }.compactMap { word in
                if word.hasPrefix("org:") { return login(word.dropFirst(4)) }
                if word.hasPrefix("user:") { return login(word.dropFirst(5)) }
                if word.hasPrefix("repo:") { return repository(Swift.String(word.dropFirst(5))) }
                return nil
            }
        }
    }

    extension GitHub.API.CLI.Command {
        private static func repository(_ text: Swift.String) -> Swift.String? {
            if let owner = address(text) { return owner }
            guard !text.contains("://"), !text.contains("@") else { return nil }
            var parts = text.split(separator: "/", omittingEmptySubsequences: false)
            if parts.count == 3, parts[0].lowercased() == "github.com" { parts.removeFirst() }
            guard parts.count == 2, !parts[1].isEmpty else { return nil }
            return login(parts[0])
        }

        private static func address(_ text: Swift.String) -> Swift.String? {
            if let slug = GitHub.API.Repository.Slug(remote: text) {
                return login(Swift.Substring(slug.owner.underlying))
            }
            guard let separator = text.firstRange(of: "://"),
                ["http", "https"].contains(text[..<separator.lowerBound].lowercased())
            else { return nil }
            let parts = text[separator.upperBound...].prefix { $0 != "?" && $0 != "#" }.split(separator: "/")
            guard parts.count > 1 else { return nil }
            switch parts[0].lowercased() {
            case "github.com", "www.github.com":
                guard parts[1] == "orgs" || parts[1] == "users" else { return login(parts[1]) }
                return parts.count > 2 ? login(parts[2]) : nil

            case "api.github.com":
                return endpoint(parts.dropFirst(), checkout: nil)

            default:
                return nil
            }
        }

        private static func endpoint(
            _ segments: ArraySlice<Swift.Substring>,
            checkout: Swift.String?
        ) -> Swift.String? {
            guard let first = segments.first, ["repos", "orgs", "users"].contains(first),
                let second = segments.dropFirst().first
            else { return nil }
            return second == "{owner}" ? checkout : login(second)
        }

        private static func login(_ text: Swift.Substring) -> Swift.String? {
            guard !text.isEmpty, text.first != "-",
                text.allSatisfy({ $0.isASCII && ($0.isLetter || $0.isNumber || $0 == "-" || $0 == "_") })
            else { return nil }
            return Swift.String(text)
        }
    }
#endif
