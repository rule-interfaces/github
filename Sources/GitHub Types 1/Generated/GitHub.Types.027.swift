import Coder_Macros
public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingUsageReport: Hashable, Sendable, JSON.Coded {
        @Named("usageItems")
        public var usageItems: [GitHub.BillingUsageReport.UsageItems]?

        public init(usageItems: [GitHub.BillingUsageReport.UsageItems]? = nil) {
            self.usageItems = usageItems
        }
    }
}

extension GitHub.BillingUsageReport {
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
        @Named("organizationName")
        public var organizationName: Swift.String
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
            organizationName: Swift.String,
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
            self.organizationName = organizationName
            self.repositoryName = repositoryName
        }
    }
}
