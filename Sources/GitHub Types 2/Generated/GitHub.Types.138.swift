public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleSuiteRequiredStatusChecks: Hashable, Sendable, JSON.Coded {
        public var checks: [GitHub.RuleSuiteRequiredStatusChecks.Checks]?

        public init(checks: [GitHub.RuleSuiteRequiredStatusChecks.Checks]? = nil) {
            self.checks = checks
        }
    }
}

extension GitHub.RuleSuiteRequiredStatusChecks.Checks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var slug: Swift.String?
        public var name: Swift.String?

        public init(id: Int64? = nil, slug: Swift.String? = nil, name: Swift.String? = nil) {
            self.id = id
            self.slug = slug
            self.name = name
        }
    }
}

extension GitHub.RuleSuiteRequiredStatusChecks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Checks: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var context: Swift.String?
        public var state: Swift.String?
        public var type: Swift.String?
        public var app: GitHub.RuleSuiteRequiredStatusChecks.Checks.App?

        public init(id: Int64? = nil, context: Swift.String? = nil, state: Swift.String? = nil, type: Swift.String? = nil, app: GitHub.RuleSuiteRequiredStatusChecks.Checks.App? = nil) {
            self.id = id
            self.context = context
            self.state = state
            self.type = type
            self.app = app
        }
    }
}
