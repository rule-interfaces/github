public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketplaceListingPlan: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var accountsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var id: Int64
        public var number: Int64
        public var name: Swift.String
        public var description: Swift.String
        public var monthlyPriceInCents: Int64
        public var yearlyPriceInCents: Int64
        public var priceModel: GitHub.MarketplaceListingPlan.PriceModel
        public var hasFreeTrial: Bool
        public var state: Swift.String
        public var bullets: [Swift.String]
        public var unitName: Swift.String?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            accountsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            id: Int64,
            number: Int64,
            name: Swift.String,
            description: Swift.String,
            monthlyPriceInCents: Int64,
            yearlyPriceInCents: Int64,
            priceModel: GitHub.MarketplaceListingPlan.PriceModel,
            hasFreeTrial: Bool,
            state: Swift.String,
            bullets: [Swift.String],
            unitName: Swift.String? = nil
        ) {
            self.url = url
            self.accountsUrl = accountsUrl
            self.id = id
            self.number = number
            self.name = name
            self.description = description
            self.monthlyPriceInCents = monthlyPriceInCents
            self.yearlyPriceInCents = yearlyPriceInCents
            self.priceModel = priceModel
            self.hasFreeTrial = hasFreeTrial
            self.state = state
            self.bullets = bullets
            self.unitName = unitName
        }
    }
}

extension GitHub.MarketplaceListingPlan.PriceModel {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "FREE": .free
            case "FLAT_RATE": .flatRate
            case "PER_UNIT": .perUnit
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .free: "FREE"
        case .flatRate: "FLAT_RATE"
        case .perUnit: "PER_UNIT"
        case .other(let value): value
        }
    }
}

extension GitHub.MarketplaceListingPlan {
    public enum PriceModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case free
        case flatRate
        case perUnit
        case other(Swift.String)
    }
}
