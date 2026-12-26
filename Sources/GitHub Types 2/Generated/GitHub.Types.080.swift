public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependabotMultiEcosystemGroupUpdate: Hashable, Sendable, JSON.Coded {
        public var multiEcosystemGroup: Swift.String
        public var jobs: [GitHub.DependabotUpdateJob]

        public init(multiEcosystemGroup: Swift.String, jobs: [GitHub.DependabotUpdateJob]) {
            self.multiEcosystemGroup = multiEcosystemGroup
            self.jobs = jobs
        }
    }
}
