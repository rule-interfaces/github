public import Coder
public import GitHub
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationActionsVariable: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var value: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var visibility: GitHub.OrganizationActionsVariable.Visibility
        public var selectedRepositoriesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            name: Swift.String,
            value: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            visibility: GitHub.OrganizationActionsVariable.Visibility,
            selectedRepositoriesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.name = name
            self.value = value
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.visibility = visibility
            self.selectedRepositoriesUrl = selectedRepositoriesUrl
        }
    }
}

extension GitHub.OrganizationActionsVariable.Visibility {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "all": .all
            case "private": .`private`
            case "selected": .selected
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .all: "all"
        case .`private`: "private"
        case .selected: "selected"
        case .other(let value): value
        }
    }
}

extension GitHub.OrganizationActionsVariable {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case `private`
        case selected
        case other(Swift.String)
    }
}
