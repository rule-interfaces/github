public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Link: Hashable, Sendable, JSON.Coded {
        public var href: Swift.String

        public init(href: Swift.String) {
            self.href = href
        }
    }
}
