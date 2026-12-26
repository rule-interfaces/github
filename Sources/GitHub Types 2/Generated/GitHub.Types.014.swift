public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketplacePurchase: Hashable, Sendable, JSON.Coded {
        public var url: Swift.String
        public var type: Swift.String
        public var id: Int64
        public var login: Swift.String
        public var marketplacePurchase: GitHub.MarketplacePurchase.MarketplacePurchaseValue
        public var organizationBillingEmail: Swift.String?
        public var email: Swift.String?
        public var marketplacePendingChange: GitHub.MarketplacePurchase.MarketplacePendingChange?

        public init(
            url: Swift.String,
            type: Swift.String,
            id: Int64,
            login: Swift.String,
            marketplacePurchase: GitHub.MarketplacePurchase.MarketplacePurchaseValue,
            organizationBillingEmail: Swift.String? = nil,
            email: Swift.String? = nil,
            marketplacePendingChange: GitHub.MarketplacePurchase.MarketplacePendingChange? = nil
        ) {
            self.url = url
            self.type = type
            self.id = id
            self.login = login
            self.marketplacePurchase = marketplacePurchase
            self.organizationBillingEmail = organizationBillingEmail
            self.email = email
            self.marketplacePendingChange = marketplacePendingChange
        }
    }
}

extension GitHub.MarketplacePurchase {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketplacePendingChange: Hashable, Sendable, JSON.Coded {
        public var isInstalled: Bool?
        public var effectiveDate: Swift.String?
        public var unitCount: Int64?
        public var id: Int64?
        public var plan: GitHub.MarketplaceListingPlan?

        public init(isInstalled: Bool? = nil, effectiveDate: Swift.String? = nil, unitCount: Int64? = nil, id: Int64? = nil, plan: GitHub.MarketplaceListingPlan? = nil) {
            self.isInstalled = isInstalled
            self.effectiveDate = effectiveDate
            self.unitCount = unitCount
            self.id = id
            self.plan = plan
        }
    }
}

extension GitHub.MarketplacePurchase {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketplacePurchaseValue: Hashable, Sendable, JSON.Coded {
        public var billingCycle: Swift.String?
        public var nextBillingDate: Swift.String?
        public var isInstalled: Bool?
        public var unitCount: Int64?
        public var onFreeTrial: Bool?
        public var freeTrialEndsOn: Swift.String?
        public var updatedAt: Swift.String?
        public var plan: GitHub.MarketplaceListingPlan?

        public init(
            billingCycle: Swift.String? = nil,
            nextBillingDate: Swift.String? = nil,
            isInstalled: Bool? = nil,
            unitCount: Int64? = nil,
            onFreeTrial: Bool? = nil,
            freeTrialEndsOn: Swift.String? = nil,
            updatedAt: Swift.String? = nil,
            plan: GitHub.MarketplaceListingPlan? = nil
        ) {
            self.billingCycle = billingCycle
            self.nextBillingDate = nextBillingDate
            self.isInstalled = isInstalled
            self.unitCount = unitCount
            self.onFreeTrial = onFreeTrial
            self.freeTrialEndsOn = freeTrialEndsOn
            self.updatedAt = updatedAt
            self.plan = plan
        }
    }
}
