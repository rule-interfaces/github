public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunnerGroupsOrg: Hashable, Sendable, JSON.Coded {
        public var id: Double
        public var name: Swift.String
        public var visibility: Swift.String
        public var `default`: Bool
        public var runnersUrl: Swift.String
        public var inherited: Bool
        public var allowsPublicRepositories: Bool
        public var selectedRepositoriesUrl: Swift.String?
        public var hostedRunnersUrl: Swift.String?
        public var networkConfigurationId: Swift.String?
        public var inheritedAllowsPublicRepositories: Bool?
        public var workflowRestrictionsReadOnly: Bool?
        public var restrictedToWorkflows: Bool?
        public var selectedWorkflows: [Swift.String]?

        public init(
            id: Double,
            name: Swift.String,
            visibility: Swift.String,
            default: Bool,
            runnersUrl: Swift.String,
            inherited: Bool,
            allowsPublicRepositories: Bool,
            selectedRepositoriesUrl: Swift.String? = nil,
            hostedRunnersUrl: Swift.String? = nil,
            networkConfigurationId: Swift.String? = nil,
            inheritedAllowsPublicRepositories: Bool? = nil,
            workflowRestrictionsReadOnly: Bool? = nil,
            restrictedToWorkflows: Bool? = nil,
            selectedWorkflows: [Swift.String]? = nil
        ) {
            self.id = id
            self.name = name
            self.visibility = visibility
            self.`default` = `default`
            self.runnersUrl = runnersUrl
            self.inherited = inherited
            self.allowsPublicRepositories = allowsPublicRepositories
            self.selectedRepositoriesUrl = selectedRepositoriesUrl
            self.hostedRunnersUrl = hostedRunnersUrl
            self.networkConfigurationId = networkConfigurationId
            self.inheritedAllowsPublicRepositories = inheritedAllowsPublicRepositories
            self.workflowRestrictionsReadOnly = workflowRestrictionsReadOnly
            self.restrictedToWorkflows = restrictedToWorkflows
            self.selectedWorkflows = selectedWorkflows
        }
    }
}
