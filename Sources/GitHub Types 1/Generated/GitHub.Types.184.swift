public import Coder
import Coder_Macros
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Budget: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var budgetType: GitHub.Budget.BudgetType
        public var budgetAmount: Int64
        public var preventFurtherUsage: Bool
        public var budgetScope: GitHub.Budget.BudgetScope
        public var budgetProductSku: Swift.String
        public var budgetAlerting: GitHub.Budget.BudgetAlerting
        public var budgetEntityName: Swift.String?
        public var budgetEntityId: Swift.String?
        public var user: Swift.String?
        public var consumedAmount: Double?
        public var budgetThresholds: [Swift.String: GitHub.Budget.BudgetThresholds]?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            id: Swift.String,
            budgetType: GitHub.Budget.BudgetType,
            budgetAmount: Int64,
            preventFurtherUsage: Bool,
            budgetScope: GitHub.Budget.BudgetScope,
            budgetProductSku: Swift.String,
            budgetAlerting: GitHub.Budget.BudgetAlerting,
            budgetEntityName: Swift.String? = nil,
            budgetEntityId: Swift.String? = nil,
            user: Swift.String? = nil,
            consumedAmount: Double? = nil,
            budgetThresholds: [Swift.String: GitHub.Budget.BudgetThresholds]? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.id = id
            self.budgetType = budgetType
            self.budgetAmount = budgetAmount
            self.preventFurtherUsage = preventFurtherUsage
            self.budgetScope = budgetScope
            self.budgetProductSku = budgetProductSku
            self.budgetAlerting = budgetAlerting
            self.budgetEntityName = budgetEntityName
            self.budgetEntityId = budgetEntityId
            self.user = user
            self.consumedAmount = consumedAmount
            self.budgetThresholds = budgetThresholds
            self.expiresAt = expiresAt
        }
    }
}

extension GitHub.Budget.BudgetType {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("SkuPricing")].contains(json) { return .skuPricing(try Swift.String.coder.parse(json: json)) }
                if json.isString && [.string("ProductPricing")].contains(json) { return .productPricing(try Swift.String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .skuPricing(let value): try Swift.String.coder.json(value)
                case .productPricing(let value): try Swift.String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.Budget.BudgetScope {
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

extension GitHub.Budget {
    public enum BudgetType: Hashable, Sendable, JSON.Coded {
        indirect case skuPricing(Swift.String)
        indirect case productPricing(Swift.String)
        case other(JSON)
    }
}

extension GitHub.Budget {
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

extension GitHub.Budget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetThresholds: Hashable, Sendable, JSON.Coded {
        @Named("userCount")
        public var userCount: Int64

        public init(userCount: Int64) {
            self.userCount = userCount
        }
    }
}

extension GitHub.Budget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetAlerting: Hashable, Sendable, JSON.Coded {
        public var willAlert: Bool
        public var alertRecipients: [Swift.String]

        public init(willAlert: Bool, alertRecipients: [Swift.String]) {
            self.willAlert = willAlert
            self.alertRecipients = alertRecipients
        }
    }
}
