public import GitHub
public import GitHub_API_Contracts_8
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.App.Hook {
    public struct Deliveries: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.App.Hook {
    public var deliveries: GitHub.Path.App.Hook.Deliveries { .init(contract: contract) }
}

extension GitHub.Path.App.Hook.Deliveries {
    public func list(
        perPage: Int64? = nil,
        cursor: Swift.String? = nil,
        status: GitHubContracts8.App.Hook.Deliveries.Request.ListQuery.Status? = nil
    ) async throws(GitHub.Failure) -> [GitHub.HookDeliveryItem] {
        try await self.contract.app.hook.deliveries.list(GitHubContracts8.App.Hook.Deliveries.Request.ListQuery(perPage: perPage, cursor: cursor, status: status))
    }
}
