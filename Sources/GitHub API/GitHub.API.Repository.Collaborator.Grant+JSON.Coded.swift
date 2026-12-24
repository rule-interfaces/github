public import JSON

extension GitHub.API.Repository.Collaborator.Grant {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("permission", JSON.String())
        )

        public init() {}
    }
}

extension GitHub.API.Repository.Collaborator.Grant.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Repository.Collaborator.Grant {
        let text = try object.parse(&input)
        guard let permission = GitHub.API.Repository.Collaborator.Permission(rawValue: text) else {
            throw .typeMismatch(expected: "permission", got: text)
        }
        return GitHub.API.Repository.Collaborator.Grant(permission: permission)
    }

    public func serialize(_ output: borrowing GitHub.API.Repository.Collaborator.Grant, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(output.permission.rawValue, into: &buffer)
    }
}

extension GitHub.API.Repository.Collaborator.Grant: JSON.Coded {
    public static var coder: Coder { Coder() }
}
