extension GitHub.GraphQL.Owner {
    @frozen public enum Kind: String, Equatable, Hashable, Sendable {
        case organization = "Organization"
        case user = "User"
    }
}
