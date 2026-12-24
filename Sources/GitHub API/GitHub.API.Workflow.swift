public import Tagged

extension GitHub.API {
    public enum Workflow: Sendable {}
}

extension GitHub.API.Workflow {
    public typealias ID = Tagged<GitHub.API.Workflow, UInt64>
}
