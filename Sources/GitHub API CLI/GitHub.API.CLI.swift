#if CLI
    public import GitHub_API
    internal import HTTP_Router_Interface

    extension GitHub.API {
        @frozen public struct CLI: Sendable {
            public let command: [Swift.String]

            public init(command: [Swift.String] = ["gh"]) {
                self.command = command
            }
        }
    }

    extension GitHub.API.CLI {
        public var api: GitHub.API { GitHub.API(over: self) }
    }

    extension GitHub.API.CLI: Swift.Hashable {}
#endif
