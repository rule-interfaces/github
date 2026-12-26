public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hovercard: Hashable, Sendable, JSON.Coded {
        public var contexts: [GitHub.Hovercard.Contexts]

        public init(contexts: [GitHub.Hovercard.Contexts]) {
            self.contexts = contexts
        }
    }
}

extension GitHub.Hovercard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contexts: Hashable, Sendable, JSON.Coded {
        public var message: Swift.String
        public var octicon: Swift.String

        public init(message: Swift.String, octicon: Swift.String) {
            self.message = message
            self.octicon = octicon
        }
    }
}
