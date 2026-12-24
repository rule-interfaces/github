extension GitHub.API.Repository.Collaborator {
    @frozen public enum Invitation: Hashable, Sendable {
        case invited
        case existing
    }
}
