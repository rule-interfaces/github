public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkSettings: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var name: Swift.String
        public var subnetId: Swift.String
        public var region: Swift.String
        public var networkConfigurationId: Swift.String?

        public init(id: Swift.String, name: Swift.String, subnetId: Swift.String, region: Swift.String, networkConfigurationId: Swift.String? = nil) {
            self.id = id
            self.name = name
            self.subnetId = subnetId
            self.region = region
            self.networkConfigurationId = networkConfigurationId
        }
    }
}
