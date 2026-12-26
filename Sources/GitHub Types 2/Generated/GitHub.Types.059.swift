public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimitOverview: Hashable, Sendable, JSON.Coded {
        public var resources: GitHub.RateLimitOverview.Resources
        public var rate: GitHub.RateLimit

        public init(resources: GitHub.RateLimitOverview.Resources, rate: GitHub.RateLimit) {
            self.resources = resources
            self.rate = rate
        }
    }
}

extension GitHub.RateLimitOverview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resources: Hashable, Sendable, JSON.Coded {
        public var core: GitHub.RateLimit
        public var search: GitHub.RateLimit
        public var graphql: GitHub.RateLimit?
        public var codeSearch: GitHub.RateLimit?
        public var sourceImport: GitHub.RateLimit?
        public var integrationManifest: GitHub.RateLimit?
        public var actionsRunnerRegistration: GitHub.RateLimit?
        public var scim: GitHub.RateLimit?
        public var dependencySnapshots: GitHub.RateLimit?
        public var dependencySbom: GitHub.RateLimit?
        public var codeScanningAutofix: GitHub.RateLimit?
        public var copilotUsageRecords: GitHub.RateLimit?

        public init(
            core: GitHub.RateLimit,
            search: GitHub.RateLimit,
            graphql: GitHub.RateLimit? = nil,
            codeSearch: GitHub.RateLimit? = nil,
            sourceImport: GitHub.RateLimit? = nil,
            integrationManifest: GitHub.RateLimit? = nil,
            actionsRunnerRegistration: GitHub.RateLimit? = nil,
            scim: GitHub.RateLimit? = nil,
            dependencySnapshots: GitHub.RateLimit? = nil,
            dependencySbom: GitHub.RateLimit? = nil,
            codeScanningAutofix: GitHub.RateLimit? = nil,
            copilotUsageRecords: GitHub.RateLimit? = nil
        ) {
            self.core = core
            self.search = search
            self.graphql = graphql
            self.codeSearch = codeSearch
            self.sourceImport = sourceImport
            self.integrationManifest = integrationManifest
            self.actionsRunnerRegistration = actionsRunnerRegistration
            self.scim = scim
            self.dependencySnapshots = dependencySnapshots
            self.dependencySbom = dependencySbom
            self.codeScanningAutofix = codeScanningAutofix
            self.copilotUsageRecords = copilotUsageRecords
        }
    }
}
