public import GitHub
public import GitHub_Types_1
public import JSON

extension GitHub {
    public enum ActionsRule: Hashable, Sendable, JSON.Coded {
        indirect case actionsRuleRestrictActionsActors(GitHub.ActionsRuleRestrictActionsActors)
        indirect case actionsRuleRestrictActionEvents(GitHub.ActionsRuleRestrictActionEvents)
        indirect case actionsRuleRequireLockfile(GitHub.ActionsRuleRequireLockfile)
        case other(JSON)
    }
}

extension GitHub.ActionsRule {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("restrict_actions_actors") {
                    return .actionsRuleRestrictActionsActors(try GitHub.ActionsRuleRestrictActionsActors.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("restrict_action_events") { return .actionsRuleRestrictActionEvents(try GitHub.ActionsRuleRestrictActionEvents.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("require_lockfile") { return .actionsRuleRequireLockfile(try GitHub.ActionsRuleRequireLockfile.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .actionsRuleRestrictActionsActors(let value): try GitHub.ActionsRuleRestrictActionsActors.coder.json(value)
                case .actionsRuleRestrictActionEvents(let value): try GitHub.ActionsRuleRestrictActionEvents.coder.json(value)
                case .actionsRuleRequireLockfile(let value): try GitHub.ActionsRuleRequireLockfile.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
