public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicIp: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var prefix: Swift.String?
        public var length: Int64?

        public init(enabled: Bool? = nil, prefix: Swift.String? = nil, length: Int64? = nil) {
            self.enabled = enabled
            self.prefix = prefix
            self.length = length
        }
    }
}
