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
    public struct RepositoryRuleset: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: Swift.String
        public var source: Swift.String
        public var enforcement: GitHub.RepositoryRuleset.Enforcement
        public var target: GitHub.RepositoryRuleset.Target?
        public var sourceType: GitHub.RepositoryRuleset.SourceType?
        public var bypassActors: [GitHub.RepositoryRulesetBypassActor]?
        public var currentUserCanBypass: GitHub.RepositoryRuleset.CurrentUserCanBypass?
        public var nodeId: Swift.String?
        @Named("_links")
        public var links: GitHub.RepositoryRuleset.Links?
        public var conditions: GitHub.RepositoryRuleset.Conditions?
        public var rules: [GitHub.RepositoryRule]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Int64,
            name: Swift.String,
            source: Swift.String,
            enforcement: GitHub.RepositoryRuleset.Enforcement,
            target: GitHub.RepositoryRuleset.Target? = nil,
            sourceType: GitHub.RepositoryRuleset.SourceType? = nil,
            bypassActors: [GitHub.RepositoryRulesetBypassActor]? = nil,
            currentUserCanBypass: GitHub.RepositoryRuleset.CurrentUserCanBypass? = nil,
            nodeId: Swift.String? = nil,
            links: GitHub.RepositoryRuleset.Links? = nil,
            conditions: GitHub.RepositoryRuleset.Conditions? = nil,
            rules: [GitHub.RepositoryRule]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.name = name
            self.source = source
            self.enforcement = enforcement
            self.target = target
            self.sourceType = sourceType
            self.bypassActors = bypassActors
            self.currentUserCanBypass = currentUserCanBypass
            self.nodeId = nodeId
            self.links = links
            self.conditions = conditions
            self.rules = rules
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension GitHub.RepositoryRuleset.Target {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "branch": .branch
            case "tag": .tag
            case "push": .push
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .branch: "branch"
        case .tag: "tag"
        case .push: "push"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleset.SourceType {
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

extension GitHub.RepositoryRuleset.Enforcement {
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

extension GitHub.RepositoryRuleset.CurrentUserCanBypass {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "always": .always
            case "pull_requests_only": .pullRequestsOnly
            case "never": .never
            case "exempt": .exempt
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .always: "always"
        case .pullRequestsOnly: "pull_requests_only"
        case .never: "never"
        case .exempt: "exempt"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleset.Links {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfValue: Hashable, Sendable, JSON.Coded {
        public var href: Swift.String?

        public init(href: Swift.String? = nil) {
            self.href = href
        }
    }
}

extension GitHub.RepositoryRuleset.Links {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Html: Hashable, Sendable, JSON.Coded {
        public var href: Swift.String?

        public init(href: Swift.String? = nil) {
            self.href = href
        }
    }
}

extension GitHub.RepositoryRuleset.Conditions {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .repositoryRulesetConditions(try GitHub.RepositoryRulesetConditions.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .orgRulesetConditions(try GitHub.OrgRulesetConditions.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .repositoryRulesetConditions(let value): try GitHub.RepositoryRulesetConditions.coder.json(value)
                case .orgRulesetConditions(let value): try GitHub.OrgRulesetConditions.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.RepositoryRuleset {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case branch
        case tag
        case push
        case repository
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleset {
    public enum SourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case enterprise
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleset {
    public enum Enforcement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case active
        case evaluate
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleset {
    public enum CurrentUserCanBypass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case pullRequestsOnly
        case never
        case exempt
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleset {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: GitHub.RepositoryRuleset.Links.SelfValue?
        public var html: GitHub.RepositoryRuleset.Links.Html?

        public init(self _self: GitHub.RepositoryRuleset.Links.SelfValue? = nil, html: GitHub.RepositoryRuleset.Links.Html? = nil) {
            self.`self` = _self
            self.html = html
        }
    }
}

extension GitHub.RepositoryRuleset {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case repositoryRulesetConditions(GitHub.RepositoryRulesetConditions)
        indirect case orgRulesetConditions(GitHub.OrgRulesetConditions)
        case other(JSON)
    }
}
