import Coder_Macros
public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingUsageReportUser: Hashable, Sendable, JSON.Coded {
        @Named("usageItems")
        public var usageItems: [GitHub.BillingUsageReportUser.UsageItems]?

        public init(usageItems: [GitHub.BillingUsageReportUser.UsageItems]? = nil) {
            self.usageItems = usageItems
        }
    }
}

extension GitHub.BillingUsageReportUser {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageItems: Hashable, Sendable, JSON.Coded {
        public var date: Swift.String
        public var product: Swift.String
        public var sku: Swift.String
        public var quantity: Int64
        @Named("unitType")
        public var unitType: Swift.String
        @Named("pricePerUnit")
        public var pricePerUnit: Double
        @Named("grossAmount")
        public var grossAmount: Double
        @Named("discountAmount")
        public var discountAmount: Double
        @Named("netAmount")
        public var netAmount: Double
        @Named("repositoryName")
        public var repositoryName: Swift.String?

        public init(
            date: Swift.String,
            product: Swift.String,
            sku: Swift.String,
            quantity: Int64,
            unitType: Swift.String,
            pricePerUnit: Double,
            grossAmount: Double,
            discountAmount: Double,
            netAmount: Double,
            repositoryName: Swift.String? = nil
        ) {
            self.date = date
            self.product = product
            self.sku = sku
            self.quantity = quantity
            self.unitType = unitType
            self.pricePerUnit = pricePerUnit
            self.grossAmount = grossAmount
            self.discountAmount = discountAmount
            self.netAmount = netAmount
            self.repositoryName = repositoryName
        }
    }
}
