public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        public var url: Swift.String
        public var id: Int64
        public var nodeId: Swift.String
        public var state: Swift.String
        public var context: Swift.String
        public var createdAt: Swift.String
        public var updatedAt: Swift.String
        public var avatarUrl: Swift.String?
        public var description: Swift.String?
        public var targetUrl: Swift.String?
        public var creator: GitHub.NullableSimpleUser?

        public init(
            url: Swift.String,
            id: Int64,
            nodeId: Swift.String,
            state: Swift.String,
            context: Swift.String,
            createdAt: Swift.String,
            updatedAt: Swift.String,
            avatarUrl: Swift.String? = nil,
            description: Swift.String? = nil,
            targetUrl: Swift.String? = nil,
            creator: GitHub.NullableSimpleUser? = nil
        ) {
            self.url = url
            self.id = id
            self.nodeId = nodeId
            self.state = state
            self.context = context
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.avatarUrl = avatarUrl
            self.description = description
            self.targetUrl = targetUrl
            self.creator = creator
        }
    }
}
