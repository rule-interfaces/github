#if CLI
    public import GitHub_API
    internal import Tagged

    extension GitHub.API.CLI {
        public enum Owners: Sendable {
            case one(GitHub.API.Owner.Login)
            case several([GitHub.API.Owner.Login])
            case unstated
        }
    }

    extension GitHub.API.CLI.Owners: Swift.Hashable {}

    extension GitHub.API.CLI.Owners {
        public init(arguments: [Swift.String], remote: Swift.String?) {
            let command = GitHub.API.CLI.Command(arguments)
            let checkout = remote.flatMap { GitHub.API.Repository.Slug(remote: $0) }?.owner.underlying
            let stated: [[Swift.String]] = [
                command.flagged,
                command.repositories,
                command.path(checkout: checkout),
                command.named,
            ]
            self.init(distinct: stated.first { !$0.isEmpty } ?? checkout.map { [$0] } ?? [])
        }

        private init(distinct logins: [Swift.String]) {
            var seen: Swift.Set<Swift.String> = []
            let owners = logins.filter { seen.insert($0.lowercased()).inserted }
                .map { GitHub.API.Owner.Login(_unchecked: $0) }
            switch owners.count {
            case 0: self = .unstated
            case 1: self = .one(owners[0])
            default: self = .several(owners)
            }
        }
    }
#endif
