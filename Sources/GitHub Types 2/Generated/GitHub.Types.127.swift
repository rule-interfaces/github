public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatchEvent: Hashable, Sendable, JSON.Coded {
        public var action: Swift.String

        public init(action: Swift.String) {
            self.action = action
        }
    }
}
