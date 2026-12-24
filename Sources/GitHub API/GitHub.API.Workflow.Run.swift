public import Tagged

extension GitHub.API.Workflow {
    public enum Run: Sendable {}
}

extension GitHub.API.Workflow.Run {
    public typealias ID = Tagged<GitHub.API.Workflow.Run, UInt64>
}
