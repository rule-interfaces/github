extension GitHub.Repository.Collaborator {
    @frozen public enum Invitation: Hashable, Sendable {
        case invited
        case existing
    }
}
