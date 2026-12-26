#if App && HTTPClient
    import Byte
    import GitHub_API
    import HTTP
    import IETF_RFC_9110
    import JSON

    extension GitHub.API.Owner.Tokens {
        struct Asked: Sendable {
            let owner: Login?
            let elsewhere: Bool
            let permissions: [GitHub.API.Installation.Permission]

            init?(_ request: IETF.RFC.`9110`.Message.Request<[Byte]>, parts: [String], deleting: Bool) {
                guard let permissions = Self.permissions(parts, of: request, deleting: deleting) else { return nil }
                self.owner = Self.owner(parts, of: request)
                self.elsewhere = request.method == .get && ["repos", "repositories"].contains(parts.first)
                self.permissions = permissions
            }
        }
    }

    extension GitHub.API.Owner.Tokens.Asked {
        typealias Permission = GitHub.API.Installation.Permission
        typealias Login = GitHub.API.Owner.Login

        static let reading = ["metadata", "actions", "contents", "issues"].map { Permission(name: $0, level: "read") }

        static let starting = [Permission(name: "actions", level: "write")]

        static let boarding = [Permission(name: "organization_projects", level: "write")]

        static let deletion = [Permission(name: "contents", level: "write")]

        static func parts(of request: IETF.RFC.`9110`.Message.Request<[Byte]>) -> [String]? {
            let api = "https://api.github.com/"
            guard let address = request.target.reference, address.hasPrefix(api) else { return nil }
            return address.dropFirst(api.count).prefix { $0 != "?" }.split(separator: "/").map { String($0) }
        }

        static func owner(_ parts: [String], of request: IETF.RFC.`9110`.Message.Request<[Byte]>) -> Login? {
            switch parts.first {
            case "repos", "orgs", "users": return parts.count > 1 ? Login(parts[1].lowercased()) : nil

            case "graphql":
                let owner = body(of: request)["variables"]["owner"]
                return owner.isString ? Login(String(owner).lowercased()) : nil

            default: return nil
            }
        }

        static func permissions(
            _ parts: [String],
            of request: IETF.RFC.`9110`.Message.Request<[Byte]>,
            deleting: Bool
        ) -> [Permission]? {
            if request.method == .get { return reading }
            if parts == ["graphql"], request.method == .post {
                let text = body(of: request)["query"]
                guard text.isString else { return nil }
                let query = String(text).drop(while: \.isWhitespace)
                if query.hasPrefix("query") { return reading }
                return query.hasPrefix("mutation") && query.contains("addProjectV2ItemById") ? boarding : nil
            }
            guard parts.first == "repos", parts.count > 3 else { return nil }
            let rest = parts.dropFirst(3)
            switch (request.method, rest.first) {
            case (.post, "actions") where rest.count == 4 && rest.dropFirst().first == "workflows" && rest.last == "dispatches": return starting
            case (.post, "actions") where rest.count == 4 && rest.dropFirst().first == "runs" && rest.last == "rerun-failed-jobs": return starting
            case (.delete, "git") where deleting && rest.count > 3 && rest.starts(with: ["git", "refs", "heads"]): return deletion
            default: return nil
            }
        }

        static func body(of request: IETF.RFC.`9110`.Message.Request<[Byte]>) -> JSON {
            guard let content = request.content, !content.isEmpty else { return .null }
            do throws(JSON.Error) {
                return try JSON.parse(content)
            } catch {
                return .null
            }
        }
    }
#endif
