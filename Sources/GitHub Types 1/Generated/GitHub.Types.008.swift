public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcCustomPropertyInclusion: Hashable, Sendable, JSON.Coded {
        public var customPropertyName: Swift.String
        public var inclusionSource: GitHub.OidcCustomPropertyInclusion.InclusionSource

        public init(customPropertyName: Swift.String, inclusionSource: GitHub.OidcCustomPropertyInclusion.InclusionSource) {
            self.customPropertyName = customPropertyName
            self.inclusionSource = inclusionSource
        }
    }
}

extension GitHub.OidcCustomPropertyInclusion.InclusionSource {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "organization": .organization
            case "enterprise": .enterprise
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .organization: "organization"
        case .enterprise: "enterprise"
        case .other(let value): value
        }
    }
}

extension GitHub.OidcCustomPropertyInclusion {
    public enum InclusionSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case enterprise
        case other(Swift.String)
    }
}
