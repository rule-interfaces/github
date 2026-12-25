import IETF_RFC_4648
public import JSON

extension GitHub.API.Repository.File {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("type", JSON.String()),
            JSON.Member("encoding", JSON.String()),
            JSON.Member("content", JSON.String())
        )

        public init() {}
    }
}

extension GitHub.API.Repository.File.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Repository.File {
        let (type, encoding, text) = try object.parse(&input)
        guard type == "file", encoding == "base64" else { throw .typeMismatch(expected: "file in base64", got: "\(type) in \(encoding)") }
        guard let content = IETF.RFC.`4648`.Base64.decode(text, strictness: .lenient) else { throw .typeMismatch(expected: "base64", got: text) }
        return GitHub.API.Repository.File(content: content)
    }

    public func serialize(_ output: borrowing GitHub.API.Repository.File, into buffer: inout [UInt8]) throws(JSON.Error) {
        var text = ""
        IETF.RFC.`4648`.Base64.encode(output.content, into: &text)
        try object.serialize(("file", "base64", text), into: &buffer)
    }
}

extension GitHub.API.Repository.File: JSON.Coded {
    public static var coder: Coder { Coder() }
}
