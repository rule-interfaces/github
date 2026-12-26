public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HookResponse: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var status: Swift.String?
        public var message: Swift.String?

        public init(code: Int64? = nil, status: Swift.String? = nil, message: Swift.String? = nil) {
            self.code = code
            self.status = status
            self.message = message
        }
    }
}
