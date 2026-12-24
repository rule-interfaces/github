import JSON
import Tagged

extension GitHub.API.Webhook {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Repository: Equatable, Hashable, Sendable {
        public let action: Action
        public let id: GitHub.API.Repository.ID
        public let slug: GitHub.API.Repository.Slug
        public let visibility: GitHub.API.Repository.Visibility
        public let archived: Bool
        public let description: String?
        public let former: GitHub.API.Repository.Slug?

        public init(
            action: Action,
            id: GitHub.API.Repository.ID,
            slug: GitHub.API.Repository.Slug,
            visibility: GitHub.API.Repository.Visibility,
            archived: Bool,
            description: String? = nil,
            former: GitHub.API.Repository.Slug? = nil
        ) {
            self.action = action
            self.id = id
            self.slug = slug
            self.visibility = visibility
            self.archived = archived
            self.description = description
            self.former = former
        }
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
