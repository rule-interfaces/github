import Coder_Macros
public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingPremiumRequestUsageReportUser: Hashable, Sendable, JSON.Coded {
        @Named("timePeriod")
        public var timePeriod: GitHub.BillingPremiumRequestUsageReportUser.TimePeriod
        public var user: Swift.String
        @Named("usageItems")
        public var usageItems: [GitHub.BillingPremiumRequestUsageReportUser.UsageItems]
        public var product: Swift.String?
        public var model: Swift.String?

        public init(
            timePeriod: GitHub.BillingPremiumRequestUsageReportUser.TimePeriod,
            user: Swift.String,
            usageItems: [GitHub.BillingPremiumRequestUsageReportUser.UsageItems],
            product: Swift.String? = nil,
            model: Swift.String? = nil
        ) {
            self.timePeriod = timePeriod
            self.user = user
            self.usageItems = usageItems
            self.product = product
            self.model = model
        }
    }
}

extension GitHub.BillingPremiumRequestUsageReportUser {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimePeriod: Hashable, Sendable, JSON.Coded {
        public var year: Int64
        public var month: Int64?
        public var day: Int64?

        public init(year: Int64, month: Int64? = nil, day: Int64? = nil) {
            self.year = year
            self.month = month
            self.day = day
        }
    }
}

extension GitHub.BillingPremiumRequestUsageReportUser {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageItems: Hashable, Sendable, JSON.Coded {
        public var product: Swift.String
        public var sku: Swift.String
        public var model: Swift.String
        @Named("unitType")
        public var unitType: Swift.String
        @Named("pricePerUnit")
        public var pricePerUnit: Double
        @Named("grossQuantity")
        public var grossQuantity: Double
        @Named("grossAmount")
        public var grossAmount: Double
        @Named("discountQuantity")
        public var discountQuantity: Double
        @Named("discountAmount")
        public var discountAmount: Double
        @Named("netQuantity")
        public var netQuantity: Double
        @Named("netAmount")
        public var netAmount: Double

        public init(
            product: Swift.String,
            sku: Swift.String,
            model: Swift.String,
            unitType: Swift.String,
            pricePerUnit: Double,
            grossQuantity: Double,
            grossAmount: Double,
            discountQuantity: Double,
            discountAmount: Double,
            netQuantity: Double,
            netAmount: Double
        ) {
            self.product = product
            self.sku = sku
            self.model = model
            self.unitType = unitType
            self.pricePerUnit = pricePerUnit
            self.grossQuantity = grossQuantity
            self.grossAmount = grossAmount
            self.discountQuantity = discountQuantity
            self.discountAmount = discountAmount
            self.netQuantity = netQuantity
            self.netAmount = netAmount
        }
    }
}
