public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BasicError: Hashable, Sendable, JSON.Coded {
        public var message: Swift.String?
        public var documentationUrl: Swift.String?
        public var url: Swift.String?
        public var status: Swift.String?

        public init(message: Swift.String? = nil, documentationUrl: Swift.String? = nil, url: Swift.String? = nil, status: Swift.String? = nil) {
            self.message = message
            self.documentationUrl = documentationUrl
            self.url = url
            self.status = status
        }
    }
}
