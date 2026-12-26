public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkWithType: Hashable, Sendable, JSON.Coded {
        public var href: Swift.String
        public var type: Swift.String

        public init(href: Swift.String, type: Swift.String) {
            self.href = href
            self.type = type
        }
    }
}
