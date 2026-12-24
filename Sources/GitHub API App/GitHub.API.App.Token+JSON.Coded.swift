#if App
    public import GitHub_API
    public import JSON

    extension GitHub.API.App.Token {
        public struct Coder: JSON.Coding, Sendable {
            let object = JSON.Object(
                JSON.Member("token", JSON.String()),
                JSON.Member("expires", JSON.Number<Swift.Int64>())
            )

            public init() {}
        }
    }

    extension GitHub.API.App.Token.Coder {
        public var shape: JSON.Shape { object.shape }

        public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.App.Token {
            let output = try object.parse(&input)
            return GitHub.API.App.Token(value: output.0, expires: output.1)
        }

        public func serialize(_ output: borrowing GitHub.API.App.Token, into buffer: inout [Swift.UInt8]) throws(JSON.Error) {
            try object.serialize((output.value, output.expires), into: &buffer)
        }
    }

    extension GitHub.API.App.Token: JSON.Coded {
        public static var coder: Coder { Coder() }
    }
#endif
