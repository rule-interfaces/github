public import JSON

extension GitHub.Repository.Security.Attachment {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("status", JSON.String()),
            JSON.Member("configuration", GitHub.Repository.Security.Configuration.coder)
        )

        public init() {}
    }
}

extension GitHub.Repository.Security.Attachment.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.Repository.Security.Attachment {
        let output = try object.parse(&input)
        return GitHub.Repository.Security.Attachment(state: .init(rawValue: output.0), configuration: output.1)
    }

    public func serialize(_ output: borrowing GitHub.Repository.Security.Attachment, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (output.state.rawValue, output.configuration),
            into: &buffer
        )
    }
}

extension GitHub.Repository.Security.Attachment: JSON.Coded {
    public static var coder: Coder { Coder() }
}
