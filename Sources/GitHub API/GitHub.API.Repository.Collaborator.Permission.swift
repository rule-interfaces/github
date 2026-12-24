extension GitHub.API.Repository.Collaborator {

    @frozen public enum Permission: String, Hashable, Sendable {
        case pull
        case triage
        case push
        case maintain
        case admin
    }
}
