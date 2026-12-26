public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtectedBranchRequiredStatusCheck: Hashable, Sendable, JSON.Coded {
        public var contexts: [Swift.String]
        public var checks: [GitHub.ProtectedBranchRequiredStatusCheck.Checks]
        public var url: Swift.String?
        public var enforcementLevel: Swift.String?
        public var contextsUrl: Swift.String?
        public var strict: Bool?

        public init(
            contexts: [Swift.String],
            checks: [GitHub.ProtectedBranchRequiredStatusCheck.Checks],
            url: Swift.String? = nil,
            enforcementLevel: Swift.String? = nil,
            contextsUrl: Swift.String? = nil,
            strict: Bool? = nil
        ) {
            self.contexts = contexts
            self.checks = checks
            self.url = url
            self.enforcementLevel = enforcementLevel
            self.contextsUrl = contextsUrl
            self.strict = strict
        }
    }
}

extension GitHub.ProtectedBranchRequiredStatusCheck {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Checks: Hashable, Sendable, JSON.Coded {
        public var context: Swift.String
        public var appId: Int64?

        public init(context: Swift.String, appId: Int64? = nil) {
            self.context = context
            self.appId = appId
        }
    }
}
