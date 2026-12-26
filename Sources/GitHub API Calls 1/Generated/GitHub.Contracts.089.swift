public import GitHub
public import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_1
public import GitHub_Types_2

extension GitHub.Path.Organizations.Item.Settings.Billing {
    public struct Budget: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let budgetId: Swift.String
    }
}

extension GitHub.Path.Organizations.Item.Settings.Billing {
    public func budget(_ budgetId: Swift.String) -> GitHub.Path.Organizations.Item.Settings.Billing.Budget { .init(contract: contract, org: org, budgetId: budgetId) }
}

extension GitHub.Path.Organizations.Item.Settings.Billing.Budget {
    public func get() async throws(GitHub.Failure) -> GitHub.GetBudget { try await self.contract.organizations.settings.billing.budgets.get(org: self.org, budgetId: self.budgetId) }

    public func update(
        budgetAmount: Int64? = nil,
        preventFurtherUsage: Bool? = nil,
        budgetAlerting: GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Update.BudgetAlerting? = nil,
        expiresAt: GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Update.ExpiresAt? = nil
    ) async throws(GitHub.Failure) -> GitHub.UpdateBudget {
        try await self.contract.organizations.settings.billing.budgets.update(
            org: self.org,
            budgetId: self.budgetId,
            GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Update(
                budgetAmount: budgetAmount,
                preventFurtherUsage: preventFurtherUsage,
                budgetAlerting: budgetAlerting,
                expiresAt: expiresAt
            )
        )
    }

    public func delete() async throws(GitHub.Failure) -> GitHub.DeleteBudget { try await self.contract.organizations.settings.billing.budgets.delete(org: self.org, budgetId: self.budgetId) }
}
