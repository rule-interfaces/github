public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import JSON

extension GitHub {
    public enum TimelineIssueEvents: Hashable, Sendable, JSON.Coded {
        indirect case labeledIssueEvent(GitHub.LabeledIssueEvent)
        indirect case unlabeledIssueEvent(GitHub.UnlabeledIssueEvent)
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
        indirect case timelineCommentEvent(GitHub.TimelineCommentEvent)
        indirect case timelineCrossReferencedEvent(GitHub.TimelineCrossReferencedEvent)
        indirect case timelineCommittedEvent(GitHub.TimelineCommittedEvent)
        indirect case timelineReviewedEvent(GitHub.TimelineReviewedEvent)
        indirect case timelineLineCommentedEvent(GitHub.TimelineLineCommentedEvent)
        indirect case timelineCommitCommentedEvent(GitHub.TimelineCommitCommentedEvent)
        indirect case timelineAssignedIssueEvent(GitHub.TimelineAssignedIssueEvent)
        indirect case timelineUnassignedIssueEvent(GitHub.TimelineUnassignedIssueEvent)
        indirect case stateChangeIssueEvent(GitHub.StateChangeIssueEvent)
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
        indirect case timelineConnectedEvent(GitHub.TimelineConnectedEvent)
        indirect case timelineDisconnectedEvent(GitHub.TimelineDisconnectedEvent)
        case other(JSON)
    }
}

extension GitHub.TimelineIssueEvents {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["event", "actor", "id", "node_id", "html_url", "issue_url", "author_association", "user", "url", "created_at", "updated_at"]) {
                    return .timelineCommentEvent(try GitHub.TimelineCommentEvent.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["sha", "node_id", "url", "html_url", "author", "committer", "tree", "message", "parents", "verification"]) {
                    return .timelineCommittedEvent(try GitHub.TimelineCommittedEvent.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["event", "id", "node_id", "user", "state", "commit_id", "html_url", "pull_request_url", "_links", "author_association"]) {
                    return .timelineReviewedEvent(try GitHub.TimelineReviewedEvent.coder.parse(json: json))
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
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "actor", "event", "created_at", "assignee"]) {
                    do throws(JSON.Error) {
                        return .timelineAssignedIssueEvent(try GitHub.TimelineAssignedIssueEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "actor", "event", "created_at", "assignee"]) {
                    return .timelineUnassignedIssueEvent(try GitHub.TimelineUnassignedIssueEvent.coder.parse(json: json))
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
                        return .stateChangeIssueEvent(try GitHub.StateChangeIssueEvent.coder.parse(json: json))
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
                    do throws(JSON.Error) {
                        return .blockingRemovedIssueEvent(try GitHub.BlockingRemovedIssueEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "actor", "event", "created_at"]) {
                    do throws(JSON.Error) {
                        return .timelineConnectedEvent(try GitHub.TimelineConnectedEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "url", "actor", "event", "created_at"]) {
                    return .timelineDisconnectedEvent(try GitHub.TimelineDisconnectedEvent.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["event", "created_at", "updated_at", "source"]) {
                    return .timelineCrossReferencedEvent(try GitHub.TimelineCrossReferencedEvent.coder.parse(json: json))
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .timelineLineCommentedEvent(try GitHub.TimelineLineCommentedEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .timelineCommitCommentedEvent(try GitHub.TimelineCommitCommentedEvent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .labeledIssueEvent(let value): try GitHub.LabeledIssueEvent.coder.json(value)
                case .unlabeledIssueEvent(let value): try GitHub.UnlabeledIssueEvent.coder.json(value)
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
                case .timelineCommentEvent(let value): try GitHub.TimelineCommentEvent.coder.json(value)
                case .timelineCrossReferencedEvent(let value): try GitHub.TimelineCrossReferencedEvent.coder.json(value)
                case .timelineCommittedEvent(let value): try GitHub.TimelineCommittedEvent.coder.json(value)
                case .timelineReviewedEvent(let value): try GitHub.TimelineReviewedEvent.coder.json(value)
                case .timelineLineCommentedEvent(let value): try GitHub.TimelineLineCommentedEvent.coder.json(value)
                case .timelineCommitCommentedEvent(let value): try GitHub.TimelineCommitCommentedEvent.coder.json(value)
                case .timelineAssignedIssueEvent(let value): try GitHub.TimelineAssignedIssueEvent.coder.json(value)
                case .timelineUnassignedIssueEvent(let value): try GitHub.TimelineUnassignedIssueEvent.coder.json(value)
                case .stateChangeIssueEvent(let value): try GitHub.StateChangeIssueEvent.coder.json(value)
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
                case .timelineConnectedEvent(let value): try GitHub.TimelineConnectedEvent.coder.json(value)
                case .timelineDisconnectedEvent(let value): try GitHub.TimelineDisconnectedEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
