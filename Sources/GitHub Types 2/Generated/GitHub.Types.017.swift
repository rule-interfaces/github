public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBudget: Hashable, Sendable, JSON.Coded {
        public var message: Swift.String
        public var budget: GitHub.UpdateBudget.Budget

        public init(message: Swift.String, budget: GitHub.UpdateBudget.Budget) {
            self.message = message
            self.budget = budget
        }
    }
}

extension GitHub.UpdateBudget.Budget.BudgetScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enterprise": .enterprise
            case "organization": .organization
            case "repository": .repository
            case "cost_center": .costCenter
            case "multi_user_customer": .multiUserCustomer
            case "multi_user_cost_center": .multiUserCostCenter
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enterprise: "enterprise"
        case .organization: "organization"
        case .repository: "repository"
        case .costCenter: "cost_center"
        case .multiUserCustomer: "multi_user_customer"
        case .multiUserCostCenter: "multi_user_cost_center"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension GitHub.UpdateBudget.Budget.BudgetType {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("ProductPricing")].contains(json) { return .productPricing(try Swift.String.coder.parse(json: json)) }
                if json.isString && [.string("SkuPricing")].contains(json) { return .skuPricing(try Swift.String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .productPricing(let value): try Swift.String.coder.json(value)
                case .skuPricing(let value): try Swift.String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.UpdateBudget.Budget {
    public enum BudgetScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case organization
        case repository
        case costCenter
        case multiUserCustomer
        case multiUserCostCenter
        case user
        case other(Swift.String)
    }
}

extension GitHub.UpdateBudget.Budget {
    public enum BudgetType: Hashable, Sendable, JSON.Coded {
        indirect case productPricing(Swift.String)
        indirect case skuPricing(Swift.String)
        case other(JSON)
    }
}

extension GitHub.UpdateBudget.Budget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetAlerting: Hashable, Sendable, JSON.Coded {
        public var willAlert: Bool?
        public var alertRecipients: [Swift.String]?

        public init(willAlert: Bool? = nil, alertRecipients: [Swift.String]? = nil) {
            self.willAlert = willAlert
            self.alertRecipients = alertRecipients
        }
    }
}

extension GitHub.UpdateBudget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Budget: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String?
        public var budgetScope: GitHub.UpdateBudget.Budget.BudgetScope?
        public var budgetEntityName: Swift.String?
        public var user: Swift.String?
        public var consumedAmount: Double?
        public var budgetAmount: Int64?
        public var preventFurtherUsage: Bool?
        public var budgetProductSku: Swift.String?
        public var budgetType: GitHub.UpdateBudget.Budget.BudgetType?
        public var budgetAlerting: GitHub.UpdateBudget.Budget.BudgetAlerting?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            id: Swift.String? = nil,
            budgetScope: GitHub.UpdateBudget.Budget.BudgetScope? = nil,
            budgetEntityName: Swift.String? = nil,
            user: Swift.String? = nil,
            consumedAmount: Double? = nil,
            budgetAmount: Int64? = nil,
            preventFurtherUsage: Bool? = nil,
            budgetProductSku: Swift.String? = nil,
            budgetType: GitHub.UpdateBudget.Budget.BudgetType? = nil,
            budgetAlerting: GitHub.UpdateBudget.Budget.BudgetAlerting? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.id = id
            self.budgetScope = budgetScope
            self.budgetEntityName = budgetEntityName
            self.user = user
            self.consumedAmount = consumedAmount
            self.budgetAmount = budgetAmount
            self.preventFurtherUsage = preventFurtherUsage
            self.budgetProductSku = budgetProductSku
            self.budgetType = budgetType
            self.budgetAlerting = budgetAlerting
            self.expiresAt = expiresAt
        }
    }
}
