import Coder_Macros
public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingAiCreditUsageReportOrg: Hashable, Sendable, JSON.Coded {
        @Named("timePeriod")
        public var timePeriod: GitHub.BillingAiCreditUsageReportOrg.TimePeriod
        public var organization: Swift.String
        @Named("usageItems")
        public var usageItems: [GitHub.BillingAiCreditUsageReportOrg.UsageItems]
        public var user: Swift.String?
        public var product: Swift.String?
        public var model: Swift.String?

        public init(
            timePeriod: GitHub.BillingAiCreditUsageReportOrg.TimePeriod,
            organization: Swift.String,
            usageItems: [GitHub.BillingAiCreditUsageReportOrg.UsageItems],
            user: Swift.String? = nil,
            product: Swift.String? = nil,
            model: Swift.String? = nil
        ) {
            self.timePeriod = timePeriod
            self.organization = organization
            self.usageItems = usageItems
            self.user = user
            self.product = product
            self.model = model
        }
    }
}

extension GitHub.BillingAiCreditUsageReportOrg {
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

extension GitHub.BillingAiCreditUsageReportOrg {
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
        @Named("tokenInput")
        public var tokenInput: Int64?
        @Named("tokenOutput")
        public var tokenOutput: Int64?
        @Named("tokenImageInput")
        public var tokenImageInput: Int64?
        @Named("tokenImageOutput")
        public var tokenImageOutput: Int64?
        @Named("tokenCacheRead")
        public var tokenCacheRead: Int64?
        @Named("tokenCacheWrite")
        public var tokenCacheWrite: Int64?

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
            netAmount: Double,
            tokenInput: Int64? = nil,
            tokenOutput: Int64? = nil,
            tokenImageInput: Int64? = nil,
            tokenImageOutput: Int64? = nil,
            tokenCacheRead: Int64? = nil,
            tokenCacheWrite: Int64? = nil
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
            self.tokenInput = tokenInput
            self.tokenOutput = tokenOutput
            self.tokenImageInput = tokenImageInput
            self.tokenImageOutput = tokenImageOutput
            self.tokenCacheRead = tokenCacheRead
            self.tokenCacheWrite = tokenCacheWrite
        }
    }
}
