public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnterpriseRulesetConditionsOrganizationPropertySpec: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var propertyValues: [Swift.String]

        public init(name: Swift.String, propertyValues: [Swift.String]) {
            self.name = name
            self.propertyValues = propertyValues
        }
    }
}
