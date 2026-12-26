public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserMarketplacePurchase: Hashable, Sendable, JSON.Coded {
        public var billingCycle: Swift.String
        public var onFreeTrial: Bool
        public var account: GitHub.MarketplaceAccount
        public var plan: GitHub.MarketplaceListingPlan
        public var nextBillingDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var unitCount: Int64?
        public var freeTrialEndsOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            billingCycle: Swift.String,
            onFreeTrial: Bool,
            account: GitHub.MarketplaceAccount,
            plan: GitHub.MarketplaceListingPlan,
            nextBillingDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            unitCount: Int64? = nil,
            freeTrialEndsOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.billingCycle = billingCycle
            self.onFreeTrial = onFreeTrial
            self.account = account
            self.plan = plan
            self.nextBillingDate = nextBillingDate
            self.unitCount = unitCount
            self.freeTrialEndsOn = freeTrialEndsOn
            self.updatedAt = updatedAt
        }
    }
}
