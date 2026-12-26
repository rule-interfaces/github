#if App
    public import GitHub_API

    extension GitHub.App {
        @frozen public struct Permission: Sendable, Hashable, Comparable {
            public let name: Swift.String
            public let level: Swift.String

            public init(name: Swift.String, level: Swift.String) {
                self.name = name
                self.level = level
            }
        }
    }

    extension GitHub.App.Permission {
        public static func < (lhs: Self, rhs: Self) -> Swift.Bool {
            lhs.name == rhs.name ? lhs.level < rhs.level : lhs.name < rhs.name
        }
    }

    extension GitHub.App.Permission {
        public init(argument: Swift.String) throws(GitHub.App.Error) {
            guard
                let equals = argument.firstIndex(of: "="),
                !argument[argument.index(after: equals)...].contains("=")
            else {
                throw .permission("--permission expects name=level; got \(argument)")
            }
            let name = Swift.String(argument[..<equals])
            let level = Swift.String(argument[argument.index(after: equals)...])
            self.init(name: name, level: level)
            guard isWellFormed else {
                throw .permission(
                    "--permission name and level must be lowercase words; got \(argument)"
                )
            }
        }

        var isWellFormed: Swift.Bool {
            [name, level].allSatisfy { value in
                !value.isEmpty
                    && value.allSatisfy { $0 == "_" || ($0.isLetter && $0.isLowercase && $0.isASCII) }
            }
        }
    }
#endif
