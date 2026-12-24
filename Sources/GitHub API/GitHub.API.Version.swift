public import IETF_RFC_9110

extension GitHub.API {
    @frozen public struct Version: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension GitHub.API.Version: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension GitHub.API.Version: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension GitHub.API.Version {
    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "X-GitHub-Api-Version") }
}
