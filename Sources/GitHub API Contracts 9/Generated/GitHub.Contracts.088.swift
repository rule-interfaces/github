public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import GitHub_Types_2
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHubContracts9.Organizations.Settings.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Budgets: Budgets.Interface, Sendable {
        public protocol Interface {
            func list(org: Swift.String, _ query: GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.ListQuery) async throws(GitHub.Failure) -> GitHub.GetAllBudgets
            func create(org: Swift.String, _ request: GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Create) async throws(GitHub.Failure) -> GitHub.CreateBudget
            func get(org: Swift.String, budgetId: Swift.String) async throws(GitHub.Failure) -> GitHub.GetBudget
            func update(
                org: Swift.String,
                budgetId: Swift.String,
                _ request: GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Update
            ) async throws(GitHub.Failure) -> GitHub.UpdateBudget
            func delete(org: Swift.String, budgetId: Swift.String) async throws(GitHub.Failure) -> GitHub.DeleteBudget
        }
    }
}

extension GitHubContracts9.Organizations.Settings.Billing.Budgets: HTTP.Interface {}

extension GitHubContracts9.Organizations.Settings.Billing.Budgets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "organizations"
        \.org
        "settings/billing/budgets"
        HTTP.Query.form(GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.ListQuery.self)
    }
}

extension GitHubContracts9.Organizations.Settings.Billing.Budgets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "organizations"
        \.org
        "settings/billing/budgets"
        HTTP.Body.json(GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Create.self)
    }
}

extension GitHubContracts9.Organizations.Settings.Billing.Budgets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "organizations"
        \.org
        "settings/billing/budgets"
        \.budgetId
    }
}

extension GitHubContracts9.Organizations.Settings.Billing.Budgets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "organizations"
        \.org
        "settings/billing/budgets"
        \.budgetId
        HTTP.Body.json(GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Update.self)
    }
}

extension GitHubContracts9.Organizations.Settings.Billing.Budgets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "organizations"
        \.org
        "settings/billing/budgets"
        \.budgetId
    }
}

extension GitHubContracts9.Organizations.Settings.Billing.Budgets {
    public enum Request {}
}

extension GitHubContracts9.Organizations.Settings.Billing.Budgets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var scope: GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.ListQuery.Scope?
        public var user: Swift.String?

        public init(page: Int64? = nil, perPage: Int64? = nil, scope: GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.ListQuery.Scope? = nil, user: Swift.String? = nil) {
            self.page = page
            self.perPage = perPage
            self.scope = scope
            self.user = user
        }
    }
}

extension GitHubContracts9.Organizations.Settings.Billing.Budgets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var budgetAmount: Int64?
        public var preventFurtherUsage: Bool?
        public var budgetAlerting: GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Create.BudgetAlerting?
        public var budgetScope: GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Create.BudgetScope?
        public var budgetEntityName: Swift.String?
        public var budgetType: GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Create.BudgetType?
        public var budgetProductSku: Swift.String?
        public var user: Swift.String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            budgetAmount: Int64? = nil,
            preventFurtherUsage: Bool? = nil,
            budgetAlerting: GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Create.BudgetAlerting? = nil,
            budgetScope: GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Create.BudgetScope? = nil,
            budgetEntityName: Swift.String? = nil,
            budgetType: GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Create.BudgetType? = nil,
            budgetProductSku: Swift.String? = nil,
            user: Swift.String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.budgetAmount = budgetAmount
            self.preventFurtherUsage = preventFurtherUsage
            self.budgetAlerting = budgetAlerting
            self.budgetScope = budgetScope
            self.budgetEntityName = budgetEntityName
            self.budgetType = budgetType
            self.budgetProductSku = budgetProductSku
            self.user = user
            self.expiresAt = expiresAt
        }
    }
}

extension GitHubContracts9.Organizations.Settings.Billing.Budgets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var budgetAmount: Int64?
        public var preventFurtherUsage: Bool?
        public var budgetAlerting: GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Update.BudgetAlerting?
        public var expiresAt: GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Update.ExpiresAt?

        public init(
            budgetAmount: Int64? = nil,
            preventFurtherUsage: Bool? = nil,
            budgetAlerting: GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Update.BudgetAlerting? = nil,
            expiresAt: GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Update.ExpiresAt? = nil
        ) {
            self.budgetAmount = budgetAmount
            self.preventFurtherUsage = preventFurtherUsage
            self.budgetAlerting = budgetAlerting
            self.expiresAt = expiresAt
        }
    }
}

extension GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.ListQuery.Scope {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.ListQuery {
    public enum Scope: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case enterprise
        case organization
        case repository
        case costCenter = "cost_center"
        case multiUserCustomer = "multi_user_customer"
        case user
    }
}

extension GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Create.BudgetScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "organization": .organization
            case "repository": .repository
            case "multi_user_customer": .multiUserCustomer
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .organization: "organization"
        case .repository: "repository"
        case .multiUserCustomer: "multi_user_customer"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Create.BudgetType {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("BundlePricing")].contains(json) { return .bundlePricing(try Swift.String.coder.parse(json: json)) }
                if json.isString && [.string("ProductPricing")].contains(json) { return .productPricing(try Swift.String.coder.parse(json: json)) }
                if json.isString && [.string("SkuPricing")].contains(json) { return .skuPricing(try Swift.String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .bundlePricing(let value): try Swift.String.coder.json(value)
                case .productPricing(let value): try Swift.String.coder.json(value)
                case .skuPricing(let value): try Swift.String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Create {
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

extension GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Create {
    public enum BudgetScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case repository
        case multiUserCustomer
        case user
        case other(Swift.String)
    }
}

extension GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Create {
    public enum BudgetType: Hashable, Sendable, JSON.Coded {
        indirect case bundlePricing(Swift.String)
        indirect case productPricing(Swift.String)
        indirect case skuPricing(Swift.String)
        case other(JSON)
    }
}

extension GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Update.ExpiresAt {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Update {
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

extension GitHubContracts9.Organizations.Settings.Billing.Budgets.Request.Update {
    public enum ExpiresAt: Hashable, Sendable, JSON.Coded {
        indirect case text(Coder::Coder.Text<IETF.RFC.`3339`.FullDate>)
        indirect case integer(Int64)
        case other(JSON)
    }
}
