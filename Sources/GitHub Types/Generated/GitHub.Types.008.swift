public import GitHub
public import GitHub_Types_2
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Thread: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var repository: GitHub.MinimalRepository
        public var subject: GitHub.Thread.Subject
        public var reason: Swift.String
        public var unread: Bool
        public var updatedAt: Swift.String
        public var url: Swift.String
        public var subscriptionUrl: Swift.String
        public var lastReadAt: Swift.String?

        public init(
            id: Swift.String,
            repository: GitHub.MinimalRepository,
            subject: GitHub.Thread.Subject,
            reason: Swift.String,
            unread: Bool,
            updatedAt: Swift.String,
            url: Swift.String,
            subscriptionUrl: Swift.String,
            lastReadAt: Swift.String? = nil
        ) {
            self.id = id
            self.repository = repository
            self.subject = subject
            self.reason = reason
            self.unread = unread
            self.updatedAt = updatedAt
            self.url = url
            self.subscriptionUrl = subscriptionUrl
            self.lastReadAt = lastReadAt
        }
    }
}

extension GitHub.Thread {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subject: Hashable, Sendable, JSON.Coded {
        public var title: Swift.String
        public var url: Swift.String
        public var latestCommentUrl: Swift.String
        public var type: Swift.String

        public init(title: Swift.String, url: Swift.String, latestCommentUrl: Swift.String, type: Swift.String) {
            self.title = title
            self.url = url
            self.latestCommentUrl = latestCommentUrl
            self.type = type
        }
    }
}
