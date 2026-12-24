#if CLI
    public import GitHub_API

    extension GitHub.API.CLI {
        public enum Error: Swift.Error, Sendable, Equatable, CustomStringConvertible {
            case spawn(Swift.String)
            case exit(Swift.String)
            case malformed(Swift.String)
            case body(Swift.String)
        }
    }

    extension GitHub.API.CLI.Error {
        public var description: Swift.String {
            switch self {
            case .spawn(let message), .exit(let message), .malformed(let message), .body(let message): message
            }
        }
    }

    extension GitHub.API.CLI.Error: Swift.Hashable {}
#endif
