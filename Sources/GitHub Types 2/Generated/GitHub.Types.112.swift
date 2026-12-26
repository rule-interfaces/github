public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialAccount: Hashable, Sendable, JSON.Coded {
        public var provider: Swift.String
        public var url: Swift.String

        public init(provider: Swift.String, url: Swift.String) {
            self.provider = provider
            self.url = url
        }
    }
}
