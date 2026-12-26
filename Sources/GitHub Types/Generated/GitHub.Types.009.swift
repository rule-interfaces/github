public import Coder
import Coder_Macros
public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsPolicy: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: Swift.String
        public let target: GitHub.ActionsPolicy.Target
        public var sourceType: GitHub.ActionsPolicy.SourceType
        public var source: Swift.String
        public var enforcement: GitHub.ActionsPolicy.Enforcement
        public var conditions: GitHub.ActionsPolicy.Conditions?
        public var rules: [GitHub.ActionsRule]?
        public var nodeId: Swift.String?
        @Named("_links")
        public var links: GitHub.ActionsPolicy.Links?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Int64,
            name: Swift.String,
            sourceType: GitHub.ActionsPolicy.SourceType,
            source: Swift.String,
            enforcement: GitHub.ActionsPolicy.Enforcement,
            conditions: GitHub.ActionsPolicy.Conditions? = nil,
            rules: [GitHub.ActionsRule]? = nil,
            nodeId: Swift.String? = nil,
            links: GitHub.ActionsPolicy.Links? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.name = name
            self.sourceType = sourceType
            self.source = source
            self.enforcement = enforcement
            self.conditions = conditions
            self.rules = rules
            self.nodeId = nodeId
            self.links = links
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.target = .actions
        }

        private init(
            id: Int64,
            name: Swift.String,
            target: GitHub.ActionsPolicy.Target,
            sourceType: GitHub.ActionsPolicy.SourceType,
            source: Swift.String,
            enforcement: GitHub.ActionsPolicy.Enforcement,
            conditions: GitHub.ActionsPolicy.Conditions?,
            rules: [GitHub.ActionsRule]?,
            nodeId: Swift.String?,
            links: GitHub.ActionsPolicy.Links?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.id = id
            self.name = name
            self.target = target
            self.sourceType = sourceType
            self.source = source
            self.enforcement = enforcement
            self.conditions = conditions
            self.rules = rules
            self.nodeId = nodeId
            self.links = links
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension GitHub.ActionsPolicy.Target {
    public var description: Swift.String { rawValue }
}

extension GitHub.ActionsPolicy.SourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            case "Enterprise": .enterprise
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .enterprise: "Enterprise"
        case .other(let value): value
        }
    }
}

extension GitHub.ActionsPolicy.Enforcement {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "active": .active
            case "evaluate": .evaluate
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .disabled: "disabled"
        case .active: "active"
        case .evaluate: "evaluate"
        case .other(let value): value
        }
    }
}

extension GitHub.ActionsPolicy.Conditions {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .actionsPolicyRepoConditions(try GitHub.ActionsPolicyRepoConditions.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .actionsPolicyOrgConditions(try GitHub.ActionsPolicyOrgConditions.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .actionsPolicyEnterpriseConditions(try GitHub.ActionsPolicyEnterpriseConditions.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .actionsPolicyRepoConditions(let value): try GitHub.ActionsPolicyRepoConditions.coder.json(value)
                case .actionsPolicyOrgConditions(let value): try GitHub.ActionsPolicyOrgConditions.coder.json(value)
                case .actionsPolicyEnterpriseConditions(let value): try GitHub.ActionsPolicyEnterpriseConditions.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.ActionsPolicy.Links {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfValue: Hashable, Sendable, JSON.Coded {
        public var href: Swift.String?

        public init(href: Swift.String? = nil) {
            self.href = href
        }
    }
}

extension GitHub.ActionsPolicy.Links {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Html: Hashable, Sendable, JSON.Coded {
        public var href: Swift.String?

        public init(href: Swift.String? = nil) {
            self.href = href
        }
    }
}

extension GitHub.ActionsPolicy {
    public enum Target: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case actions
    }
}

extension GitHub.ActionsPolicy {
    public enum SourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case enterprise
        case other(Swift.String)
    }
}

extension GitHub.ActionsPolicy {
    public enum Enforcement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case active
        case evaluate
        case other(Swift.String)
    }
}

extension GitHub.ActionsPolicy {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case actionsPolicyRepoConditions(GitHub.ActionsPolicyRepoConditions)
        indirect case actionsPolicyOrgConditions(GitHub.ActionsPolicyOrgConditions)
        indirect case actionsPolicyEnterpriseConditions(GitHub.ActionsPolicyEnterpriseConditions)
        case other(JSON)
    }
}

extension GitHub.ActionsPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: GitHub.ActionsPolicy.Links.SelfValue?
        public var html: GitHub.ActionsPolicy.Links.Html?

        public init(self _self: GitHub.ActionsPolicy.Links.SelfValue? = nil, html: GitHub.ActionsPolicy.Links.Html? = nil) {
            self.`self` = _self
            self.html = html
        }
    }
}
