public import JSON

extension GitHub.API.Language {
    public struct Coder: JSON.Coding, Sendable {
        let text = JSON.String()

        public init() {}
    }
}

extension GitHub.API.Language.Coder {
    public var shape: JSON.Shape { text.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Language {
        GitHub.API.Language(name: try text.parse(&input))
    }

    public func serialize(_ output: borrowing GitHub.API.Language, into buffer: inout [UInt8]) throws(JSON.Error) {
        try text.serialize(output.name, into: &buffer)
    }
}

extension GitHub.API.Language: JSON.Coded {
    public static var coder: Coder { Coder() }
}

extension GitHub.API.Language.Coder: Swift.Hashable {}
