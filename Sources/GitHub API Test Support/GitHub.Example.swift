public import GitHub_API
public import JSON

extension GitHub {
    public enum Example {}
}

extension GitHub.Example {
    public static func text<Value: JSON.Coded>(_ sparse: String, of type: Value.Type) -> String {
        filled(sparse, as: Value.shape)
    }

    public static func list<Value: JSON.Coded>(_ sparse: String, of type: Value.Type) -> String {
        filled(sparse, as: .array(Value.shape))
    }

    public static func value<Value: JSON.Coded>(_ sparse: String, of type: Value.Type) throws(JSON.Error) -> Value {
        try Value.coder.parse(text(sparse, of: type))
    }

    static func filled(_ sparse: String, as shape: JSON.Shape) -> String {
        do throws(JSON.Error) {
            return fill(try JSON.parse(sparse), as: shape, within: [:]).serialize()
        } catch {
            preconditionFailure("an example is not JSON: \(error)")
        }
    }
}

extension GitHub.Example {
    static func fill(_ json: JSON, as shape: JSON.Shape, within named: [String: JSON.Shape]) -> JSON {
        switch shape {
        case .named(let name, let shape):
            return fill(json, as: shape, within: named.merging([name: shape]) { $1 })

        case .reference(let name):
            return named[name].map { fill(json, as: $0, within: named) } ?? json

        case .optional(let shape):
            return json.isNull ? json : fill(json, as: shape, within: named)

        case .array(let shape):
            return json.array.map { .array($0.map { fill($0, as: shape, within: named) }) } ?? json

        case .dictionary(let shape):
            return json.object.map { .object($0.map { ($0.key, fill($0.value, as: shape, within: named)) }) } ?? json

        case .object(let members):
            guard let stated = json.object else { return json }
            var filled: [(String, JSON)] = stated.map { entry in
                (entry.key, members.first { $0.key == entry.key }.map { fill(entry.value, as: $0.shape, within: named) } ?? entry.value)
            }
            for member in members where member.isRequired && !stated.contains(where: { $0.key == member.key }) {
                filled.append((member.key, blank(member.shape, within: named)))
            }
            return .object(filled)

        case .any, .string, .boolean, .integer, .number, .choice:
            return json
        }
    }

    static func blank(_ shape: JSON.Shape, within named: [String: JSON.Shape]) -> JSON {
        switch shape {
        case .any, .optional: .null
        case .string: .string("")
        case .boolean: .bool(false)
        case .integer, .number: .number(0)
        case .array: .array([])
        case .dictionary: .object([])
        case .object: fill(.object([]), as: shape, within: named)
        case .named(let name, let shape): blank(shape, within: named.merging([name: shape]) { $1 })
        case .reference(let name): named[name].map { blank($0, within: named) } ?? .null
        case .choice(let values): .string(values.first ?? "")
        }
    }
}
