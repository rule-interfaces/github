public import GitHub
public import JSON

extension GitHub.Failure {
    @frozen public struct Problem: Hashable, Sendable {
        public let message: String
        public let type: String?

        public init(message: String, type: String? = nil) {
            self.message = message
            self.type = type
        }
    }
}

extension GitHub.Failure.Problem: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("message", JSON.String()),
                JSON.Member("type", JSON.Optional(JSON.String(), nulls: .omitted), absent: .some(nil))
            ),
            forward: { (members: consuming (String, String?)) throws(JSON.Error) in Self(message: members.0, type: members.1) },
            backward: { (problem: borrowing Self) throws(JSON.Error) in (problem.message, problem.type) }
        )
    }
}
