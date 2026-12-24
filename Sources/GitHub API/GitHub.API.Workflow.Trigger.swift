public import Git
extension GitHub.API.Workflow {
    @frozen public struct Trigger: Hashable, Sendable {
        public let ref: Git.Ref.Name
        public let inputs: [String: String]

        public init(ref: Git.Ref.Name, inputs: [String: String] = [:]) {
            self.ref = ref
            self.inputs = inputs
        }
    }
}

extension GitHub.API.Workflow.Trigger {
    public init(branch: Git.Branch, inputs: [String: String] = [:]) {
        do throws(Git.Ref.Name.Error) {
            self.init(ref: try .branch(branch), inputs: inputs)
        } catch {
            preconditionFailure("a branch name gives a ref name: \(error)")
        }
    }
}
