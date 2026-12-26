public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CopilotCodeReviewRequest: Hashable, Sendable, JSON.Coded {
        public var nodeId: Swift.String
        public let state: GitHub.CopilotCodeReviewRequest.State

        public init(nodeId: Swift.String) {
            self.nodeId = nodeId
            self.state = .pending
        }

        private init(nodeId: Swift.String, state: GitHub.CopilotCodeReviewRequest.State) {
            self.nodeId = nodeId
            self.state = state
        }
    }
}

extension GitHub.CopilotCodeReviewRequest.State {
    public var description: Swift.String { rawValue }
}

extension GitHub.CopilotCodeReviewRequest {
    public enum State: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pending = "PENDING"
    }
}
