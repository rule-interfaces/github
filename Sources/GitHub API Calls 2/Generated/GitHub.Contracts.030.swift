public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Orgs.Item.Project {
    public struct View: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let projectNumber: Int64
        package let viewNumber: Int64
    }
}

extension GitHub.Path.Orgs.Item.Project {
    public func view(_ viewNumber: Int64) -> GitHub.Path.Orgs.Item.Project.View { .init(contract: contract, org: org, projectNumber: projectNumber, viewNumber: viewNumber) }
}
