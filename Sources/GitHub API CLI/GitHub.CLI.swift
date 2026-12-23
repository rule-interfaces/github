#if CLI
    public import GitHub_API
    internal import HTTP_Router_Interface

    extension GitHub {
        @frozen public struct CLI: Sendable {
            public let command: [Swift.String]

            public init(command: [Swift.String] = ["gh"]) {
                self.command = command
            }
        }
    }

    extension GitHub.CLI {
        public var api: GitHub.API { GitHub.API(over: self) }
    }

    extension GitHub.CLI: Swift.Hashable {}
#endif
