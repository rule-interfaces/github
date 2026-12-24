#if App
    public import GitHub_API

    extension GitHub.API.App {

        // UNFROZEN: a GitHub API record; more of its fields may be read.
        public struct Token: Sendable, Equatable {

            public let value: Swift.String

            public let expires: Swift.Int64

            public init(value: Swift.String, expires: Swift.Int64) {
                self.value = value
                self.expires = expires
            }
        }
    }

    extension GitHub.API.App.Token {

        public static let margin: Swift.Int64 = 300

        public func isUsable(at now: Swift.Int64) -> Swift.Bool {
            expires - now > Self.margin
        }
    }

    extension GitHub.API.App.Token: Swift.CustomStringConvertible {
        public var description: Swift.String { "GitHub.API.App.Token(value: redacted, expires: \(expires))" }
    }

    extension GitHub.API.App.Token: Swift.CustomDebugStringConvertible {
        public var debugDescription: Swift.String { description }
    }

    extension GitHub.API.App.Token: Swift.CustomReflectable {
        public var customMirror: Swift.Mirror { Swift.Mirror(self, children: ["expires": expires]) }
    }

    extension GitHub.API.App.Token: Swift.Hashable {}
#endif
