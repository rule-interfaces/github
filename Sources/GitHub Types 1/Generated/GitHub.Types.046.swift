public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodespacesPublicKey: Hashable, Sendable, JSON.Coded {
        public var keyId: Swift.String
        public var key: Swift.String
        public var id: Int64?
        public var url: Swift.String?
        public var title: Swift.String?
        public var createdAt: Swift.String?

        public init(keyId: Swift.String, key: Swift.String, id: Int64? = nil, url: Swift.String? = nil, title: Swift.String? = nil, createdAt: Swift.String? = nil) {
            self.keyId = keyId
            self.key = key
            self.id = id
            self.url = url
            self.title = title
            self.createdAt = createdAt
        }
    }
}
