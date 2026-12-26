extension GitHub.GraphQL.Account {
    @frozen public enum Kind: String, Equatable, Hashable, Sendable {
        case bot = "Bot"
        case organization = "Organization"
        case user = "User"
    }
}

extension GitHub.GraphQL.Account.Kind {
    init?(name: String, login: String) {
        if login.hasSuffix("[bot]") {
            self = .bot
        } else {
            self.init(rawValue: name)
        }
    }
}
