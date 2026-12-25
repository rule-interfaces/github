public import JSON
import Tagged

extension GitHub.API.Repository.Fork {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("organization", JSON.String()),
            JSON.Member("name", JSON.String()),
            JSON.Member("default_branch_only", JSON.Bool())
        )

        public init() {}
    }
}

extension GitHub.API.Repository.Fork.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Repository.Fork {
        let output = try object.parse(&input)
        return GitHub.API.Repository.Fork(organization: .init(output.0), name: .init(output.1), isDefaultBranchOnly: output.2)
    }

    public func serialize(_ output: borrowing GitHub.API.Repository.Fork, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize((output.organization.underlying, output.name.underlying, output.isDefaultBranchOnly), into: &buffer)
    }
}

extension GitHub.API.Repository.Fork: JSON.Coded {
    public static var coder: Coder { Coder() }
}
