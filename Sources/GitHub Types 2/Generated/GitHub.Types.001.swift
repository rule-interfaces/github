public import Form
public import GitHub
public import GitHub_Types_1

extension GitHub {
    public indirect enum WorkflowIdForm: Hashable, Sendable, Form.Coded {
        case integer(Int64)
        case text(Swift.String)
        case other(Swift.String)
    }
}

extension GitHub.WorkflowIdForm {
    public static var fields: GitHub.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = GitHub.read(Int64.fields, node) { return .integer(value) }
                if let value = GitHub.read(Swift.String.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .text(let value): try Swift.String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}
