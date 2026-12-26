import Coder_Macros
public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingUsageSummaryReportUser: Hashable, Sendable, JSON.Coded {
        @Named("timePeriod")
        public var timePeriod: GitHub.BillingUsageSummaryReportUser.TimePeriod
        public var user: Swift.String
        @Named("usageItems")
        public var usageItems: [GitHub.BillingUsageSummaryReportUser.UsageItems]
        public var repository: Swift.String?
        public var product: Swift.String?
        public var sku: Swift.String?

        public init(
            timePeriod: GitHub.BillingUsageSummaryReportUser.TimePeriod,
            user: Swift.String,
            usageItems: [GitHub.BillingUsageSummaryReportUser.UsageItems],
            repository: Swift.String? = nil,
            product: Swift.String? = nil,
            sku: Swift.String? = nil
        ) {
            self.timePeriod = timePeriod
            self.user = user
            self.usageItems = usageItems
            self.repository = repository
            self.product = product
            self.sku = sku
        }
    }
}

extension GitHub.BillingUsageSummaryReportUser {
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

extension GitHub.BillingUsageSummaryReportUser {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageItems: Hashable, Sendable, JSON.Coded {
        public var product: Swift.String
        public var sku: Swift.String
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
