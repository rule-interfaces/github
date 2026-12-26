public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsHostedRunnerMachineSpec: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var cpuCores: Int64
        public var memoryGb: Int64
        public var storageGb: Int64

        public init(id: Swift.String, cpuCores: Int64, memoryGb: Int64, storageGb: Int64) {
            self.id = id
            self.cpuCores = cpuCores
            self.memoryGb = memoryGb
            self.storageGb = storageGb
        }
    }
}

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcCustomSub: Hashable, Sendable, JSON.Coded {
        public var includeClaimKeys: [Swift.String]
        public var useImmutableSubject: Bool?

        public init(includeClaimKeys: [Swift.String], useImmutableSubject: Bool? = nil) {
            self.includeClaimKeys = includeClaimKeys
            self.useImmutableSubject = useImmutableSubject
        }
    }
}
