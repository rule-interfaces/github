public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import JSON

extension GitHub {
    public enum IssueEventForIssue: Hashable, Sendable, JSON.Coded {
        indirect case labeledIssueEvent(GitHub.LabeledIssueEvent)
        indirect case unlabeledIssueEvent(GitHub.UnlabeledIssueEvent)
        indirect case assignedIssueEvent(GitHub.AssignedIssueEvent)
        indirect case unassignedIssueEvent(GitHub.UnassignedIssueEvent)
        indirect case milestonedIssueEvent(GitHub.MilestonedIssueEvent)
        indirect case demilestonedIssueEvent(GitHub.DemilestonedIssueEvent)
        indirect case renamedIssueEvent(GitHub.RenamedIssueEvent)
        indirect case reviewRequestedIssueEvent(GitHub.ReviewRequestedIssueEvent)
        indirect case reviewRequestRemovedIssueEvent(GitHub.ReviewRequestRemovedIssueEvent)
        indirect case reviewDismissedIssueEvent(GitHub.ReviewDismissedIssueEvent)
        indirect case lockedIssueEvent(GitHub.LockedIssueEvent)
        indirect case addedToProjectIssueEvent(GitHub.AddedToProjectIssueEvent)
        indirect case movedColumnInProjectIssueEvent(GitHub.MovedColumnInProjectIssueEvent)
        indirect case removedFromProjectIssueEvent(GitHub.RemovedFromProjectIssueEvent)
        indirect case convertedNoteToIssueIssueEvent(GitHub.ConvertedNoteToIssueIssueEvent)
        indirect case issueTypeAddedIssueEvent(GitHub.IssueTypeAddedIssueEvent)
        indirect case issueTypeRemovedIssueEvent(GitHub.IssueTypeRemovedIssueEvent)
        indirect case issueTypeChangedIssueEvent(GitHub.IssueTypeChangedIssueEvent)
        indirect case subIssueAddedIssueEvent(GitHub.SubIssueAddedIssueEvent)
        indirect case subIssueRemovedIssueEvent(GitHub.SubIssueRemovedIssueEvent)
        indirect case parentIssueAddedIssueEvent(GitHub.ParentIssueAddedIssueEvent)
        indirect case parentIssueRemovedIssueEvent(GitHub.ParentIssueRemovedIssueEvent)
        indirect case blockedByAddedIssueEvent(GitHub.BlockedByAddedIssueEvent)
        indirect case blockedByRemovedIssueEvent(GitHub.BlockedByRemovedIssueEvent)
        indirect case blockingAddedIssueEvent(GitHub.BlockingAddedIssueEvent)
        indirect case blockingRemovedIssueEvent(GitHub.BlockingRemovedIssueEvent)
        case other(JSON)
    }
}

extension GitHub.IssueEventForIssue {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "actor", "event", "created_at", "assignee", "assigner"]) {
                    do throws(JSON.Error) {
                        return .assignedIssueEvent(try GitHub.AssignedIssueEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "actor", "event", "created_at", "assignee", "assigner"]) {
                    return .unassignedIssueEvent(try GitHub.UnassignedIssueEvent.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["label", "id", "node_id", "url", "actor", "event", "created_at"]) {
                    do throws(JSON.Error) {
                        return .labeledIssueEvent(try GitHub.LabeledIssueEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["label", "id", "node_id", "url", "actor", "event", "created_at"]) {
                    return .unlabeledIssueEvent(try GitHub.UnlabeledIssueEvent.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["milestone", "id", "node_id", "url", "actor", "event", "created_at"]) {
                    do throws(JSON.Error) {
                        return .milestonedIssueEvent(try GitHub.MilestonedIssueEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["milestone", "id", "node_id", "url", "actor", "event", "created_at"]) {
                    return .demilestonedIssueEvent(try GitHub.DemilestonedIssueEvent.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["rename", "id", "node_id", "url", "actor", "event", "created_at"]) {
                    return .renamedIssueEvent(try GitHub.RenamedIssueEvent.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["review_requester", "id", "node_id", "url", "actor", "event", "created_at"]) {
                    do throws(JSON.Error) {
                        return .reviewRequestedIssueEvent(try GitHub.ReviewRequestedIssueEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["review_requester", "id", "node_id", "url", "actor", "event", "created_at"]) {
                    return .reviewRequestRemovedIssueEvent(try GitHub.ReviewRequestRemovedIssueEvent.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["dismissed_review", "id", "node_id", "url", "actor", "event", "created_at"]) {
                    return .reviewDismissedIssueEvent(try GitHub.ReviewDismissedIssueEvent.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "actor", "event", "created_at"]) {
                    do throws(JSON.Error) {
                        return .lockedIssueEvent(try GitHub.LockedIssueEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "actor", "event", "created_at"]) {
                    do throws(JSON.Error) {
                        return .addedToProjectIssueEvent(try GitHub.AddedToProjectIssueEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "actor", "event", "created_at"]) {
                    do throws(JSON.Error) {
                        return .movedColumnInProjectIssueEvent(try GitHub.MovedColumnInProjectIssueEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "actor", "event", "created_at"]) {
                    do throws(JSON.Error) {
                        return .removedFromProjectIssueEvent(try GitHub.RemovedFromProjectIssueEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "actor", "event", "created_at"]) {
                    do throws(JSON.Error) {
                        return .convertedNoteToIssueIssueEvent(try GitHub.ConvertedNoteToIssueIssueEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "actor", "event", "created_at"]) {
                    do throws(JSON.Error) {
                        return .issueTypeAddedIssueEvent(try GitHub.IssueTypeAddedIssueEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "actor", "event", "created_at"]) {
                    do throws(JSON.Error) {
                        return .issueTypeRemovedIssueEvent(try GitHub.IssueTypeRemovedIssueEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "actor", "event", "created_at"]) {
                    do throws(JSON.Error) {
                        return .issueTypeChangedIssueEvent(try GitHub.IssueTypeChangedIssueEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "actor", "event", "created_at"]) {
                    do throws(JSON.Error) {
                        return .subIssueAddedIssueEvent(try GitHub.SubIssueAddedIssueEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "actor", "event", "created_at"]) {
                    do throws(JSON.Error) {
                        return .subIssueRemovedIssueEvent(try GitHub.SubIssueRemovedIssueEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "actor", "event", "created_at"]) {
                    do throws(JSON.Error) {
                        return .parentIssueAddedIssueEvent(try GitHub.ParentIssueAddedIssueEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "actor", "event", "created_at"]) {
                    do throws(JSON.Error) {
                        return .parentIssueRemovedIssueEvent(try GitHub.ParentIssueRemovedIssueEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "actor", "event", "created_at"]) {
                    do throws(JSON.Error) {
                        return .blockedByAddedIssueEvent(try GitHub.BlockedByAddedIssueEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "actor", "event", "created_at"]) {
                    do throws(JSON.Error) {
                        return .blockedByRemovedIssueEvent(try GitHub.BlockedByRemovedIssueEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "actor", "event", "created_at"]) {
                    do throws(JSON.Error) {
                        return .blockingAddedIssueEvent(try GitHub.BlockingAddedIssueEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "actor", "event", "created_at"]) {
                    return .blockingRemovedIssueEvent(try GitHub.BlockingRemovedIssueEvent.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .labeledIssueEvent(let value): try GitHub.LabeledIssueEvent.coder.json(value)
                case .unlabeledIssueEvent(let value): try GitHub.UnlabeledIssueEvent.coder.json(value)
                case .assignedIssueEvent(let value): try GitHub.AssignedIssueEvent.coder.json(value)
                case .unassignedIssueEvent(let value): try GitHub.UnassignedIssueEvent.coder.json(value)
                case .milestonedIssueEvent(let value): try GitHub.MilestonedIssueEvent.coder.json(value)
                case .demilestonedIssueEvent(let value): try GitHub.DemilestonedIssueEvent.coder.json(value)
                case .renamedIssueEvent(let value): try GitHub.RenamedIssueEvent.coder.json(value)
                case .reviewRequestedIssueEvent(let value): try GitHub.ReviewRequestedIssueEvent.coder.json(value)
                case .reviewRequestRemovedIssueEvent(let value): try GitHub.ReviewRequestRemovedIssueEvent.coder.json(value)
                case .reviewDismissedIssueEvent(let value): try GitHub.ReviewDismissedIssueEvent.coder.json(value)
                case .lockedIssueEvent(let value): try GitHub.LockedIssueEvent.coder.json(value)
                case .addedToProjectIssueEvent(let value): try GitHub.AddedToProjectIssueEvent.coder.json(value)
                case .movedColumnInProjectIssueEvent(let value): try GitHub.MovedColumnInProjectIssueEvent.coder.json(value)
                case .removedFromProjectIssueEvent(let value): try GitHub.RemovedFromProjectIssueEvent.coder.json(value)
                case .convertedNoteToIssueIssueEvent(let value): try GitHub.ConvertedNoteToIssueIssueEvent.coder.json(value)
                case .issueTypeAddedIssueEvent(let value): try GitHub.IssueTypeAddedIssueEvent.coder.json(value)
                case .issueTypeRemovedIssueEvent(let value): try GitHub.IssueTypeRemovedIssueEvent.coder.json(value)
                case .issueTypeChangedIssueEvent(let value): try GitHub.IssueTypeChangedIssueEvent.coder.json(value)
                case .subIssueAddedIssueEvent(let value): try GitHub.SubIssueAddedIssueEvent.coder.json(value)
                case .subIssueRemovedIssueEvent(let value): try GitHub.SubIssueRemovedIssueEvent.coder.json(value)
                case .parentIssueAddedIssueEvent(let value): try GitHub.ParentIssueAddedIssueEvent.coder.json(value)
                case .parentIssueRemovedIssueEvent(let value): try GitHub.ParentIssueRemovedIssueEvent.coder.json(value)
                case .blockedByAddedIssueEvent(let value): try GitHub.BlockedByAddedIssueEvent.coder.json(value)
                case .blockedByRemovedIssueEvent(let value): try GitHub.BlockedByRemovedIssueEvent.coder.json(value)
                case .blockingAddedIssueEvent(let value): try GitHub.BlockingAddedIssueEvent.coder.json(value)
                case .blockingRemovedIssueEvent(let value): try GitHub.BlockingRemovedIssueEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
