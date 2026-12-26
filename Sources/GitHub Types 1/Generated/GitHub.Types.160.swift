public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodespacesUserPublicKey: Hashable, Sendable, JSON.Coded {
        public var keyId: Swift.String
        public var key: Swift.String

        public init(keyId: Swift.String, key: Swift.String) {
            self.keyId = keyId
            self.key = key
        }
    }
}
