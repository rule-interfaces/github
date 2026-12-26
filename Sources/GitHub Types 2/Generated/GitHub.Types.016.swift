public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAllBudgets: Hashable, Sendable, JSON.Coded {
        public var budgets: [GitHub.Budget]
        public var user: Swift.String?
        public var effectiveBudget: GitHub.GetAllBudgets.EffectiveBudget?
        public var hasNextPage: Bool?
        public var totalCount: Int64?

        public init(budgets: [GitHub.Budget], user: Swift.String? = nil, effectiveBudget: GitHub.GetAllBudgets.EffectiveBudget? = nil, hasNextPage: Bool? = nil, totalCount: Int64? = nil) {
            self.budgets = budgets
            self.user = user
            self.effectiveBudget = effectiveBudget
            self.hasNextPage = hasNextPage
            self.totalCount = totalCount
        }
    }
}

extension GitHub.GetAllBudgets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EffectiveBudget: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var budgetAmount: Int64
        public var consumedAmount: Double

        public init(id: Swift.String, budgetAmount: Int64, consumedAmount: Double) {
            self.id = id
            self.budgetAmount = budgetAmount
            self.consumedAmount = consumedAmount
        }
    }
}
