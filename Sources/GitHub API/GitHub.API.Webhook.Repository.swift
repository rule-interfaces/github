import JSON
import Product_Macro
import Tagged

extension GitHub.API.Webhook {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    @Memberwise
    public struct Repository: Equatable, Hashable, Sendable {
        public let action: Action
        public let id: GitHub.API.Repository.ID
        public let slug: GitHub.API.Repository.Slug
        public let visibility: GitHub.API.Repository.Visibility
        public let archived: Bool
        @Default(nil)
        public let description: String?
        @Default(nil)
        public let former: GitHub.API.Repository.Slug?
    }
}

extension GitHub.API.Webhook.Repository {
    public init?(_ body: [UInt8]) {
        guard let json = GitHub.API.Webhook.json(body), let slug = GitHub.API.Webhook.repository(json) else { return nil }
        let repository = json["repository"]
        guard let action = Action(String(json["action"])), let id = Int64(repository["id"]).flatMap({ UInt64(exactly: $0) }) else { return nil }
        self.init(
            action: action,
            id: .init(id),
            slug: slug,
            visibility: Self.visibility(repository),
            archived: Bool(repository["archived"]) ?? false,
            description: String(Swift.Optional(repository["description"])).flatMap { $0.isEmpty ? nil : $0 },
            former: Self.former(json["changes"], of: slug)
        )
    }

    static func visibility(_ repository: JSON) -> GitHub.API.Repository.Visibility {
        guard Bool(repository["private"]) == false else {
            return GitHub.API.Repository.Visibility(rawValue: String(repository["visibility"])) == .internal ? .internal : .private
        }
        return .public
    }

    static func former(_ changes: JSON, of slug: GitHub.API.Repository.Slug) -> GitHub.API.Repository.Slug? {
        let from = changes["owner"]["from"]
        let name = String(changes["repository"]["name"]["from"])
        let logins = [String(from["organization"]["login"]), String(from["user"]["login"])]
        let owner = logins.first { !$0.isEmpty }
        guard owner != nil || !name.isEmpty else { return nil }
        return GitHub.API.Webhook.slug("\(owner ?? slug.owner.underlying)/\(name.isEmpty ? slug.name.underlying : name)")
    }
}
