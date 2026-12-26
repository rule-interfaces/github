public import Coder
public import GitHub
public import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_1
public import GitHub_Types_2
public import IETF_RFC_3339

extension GitHub.Path.Organizations.Item.Settings.Billing {
    public struct Budgets: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Organizations.Item.Settings.Billing {
    public var budgets: GitHub.Path.Organizations.Item.Settings.Billing.Budgets { .init(contract: contract, org: org) }
}

extension GitHub.Path.Organizations.Item.Settings.Billing.Budgets {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        scope: GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.ListQuery.Scope? = nil,
        user: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHub.GetAllBudgets {
        try await self.contract.organizations.settings.billing.budgets.list(
            org: self.org,
            GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.ListQuery(page: page, perPage: perPage, scope: scope, user: user)
        )
    }

    public func create(
        budgetAmount: Int64? = nil,
        preventFurtherUsage: Bool? = nil,
        budgetAlerting: GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Create.BudgetAlerting? = nil,
        budgetScope: GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Create.BudgetScope? = nil,
        budgetEntityName: Swift.String? = nil,
        budgetType: GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Create.BudgetType? = nil,
        budgetProductSku: Swift.String? = nil,
        user: Swift.String? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(GitHub.Failure) -> GitHub.CreateBudget {
        try await self.contract.organizations.settings.billing.budgets.create(
            org: self.org,
            GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Create(
                budgetAmount: budgetAmount,
                preventFurtherUsage: preventFurtherUsage,
                budgetAlerting: budgetAlerting,
                budgetScope: budgetScope,
                budgetEntityName: budgetEntityName,
                budgetType: budgetType,
                budgetProductSku: budgetProductSku,
                user: user,
                expiresAt: expiresAt
            )
        )
    }
}
