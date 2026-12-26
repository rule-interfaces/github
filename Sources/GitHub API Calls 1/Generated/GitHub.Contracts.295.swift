public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Properties {
    public struct CustomProperty: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let customPropertyName: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Properties {
    public func customProperty(_ customPropertyName: Swift.String) -> GitHub.Path.Orgs.Item.Properties.CustomProperty { .init(contract: contract, org: org, customPropertyName: customPropertyName) }
}

extension GitHub.Path.Orgs.Item.Properties.CustomProperty {
    public func get() async throws(GitHub.Failure) -> GitHub.CustomProperty { try await self.contract.orgs.properties.schema.get(org: self.org, customPropertyName: self.customPropertyName) }

    public func replace(
        valueType: GitHubContracts3.Orgs.Properties.Schema.Request.Replace.ValueType,
        required: Bool? = nil,
        defaultValue: GitHubContracts3.Orgs.Properties.Schema.Request.Replace.DefaultValue? = nil,
        description: Swift.String? = nil,
        allowedValues: [Swift.String]? = nil,
        valuesEditableBy: GitHubContracts3.Orgs.Properties.Schema.Request.Replace.ValuesEditableBy? = nil,
        regex: Swift.String? = nil,
        requireExplicitValues: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHub.CustomProperty {
        try await self.contract.orgs.properties.schema.replace(
            org: self.org,
            customPropertyName: self.customPropertyName,
            GitHubContracts3.Orgs.Properties.Schema.Request.Replace(
                valueType: valueType,
                required: required,
                defaultValue: defaultValue,
                description: description,
                allowedValues: allowedValues,
                valuesEditableBy: valuesEditableBy,
                regex: regex,
                requireExplicitValues: requireExplicitValues
            )
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.properties.schema.delete(org: self.org, customPropertyName: self.customPropertyName) }
}
