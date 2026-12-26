public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHub {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct GraphQL: GraphQL.Interface, Sendable {
        public protocol Interface {
            func repositories(_ page: GitHub.GraphQL.Owner.Repositories) async throws(GitHub.Failure) -> GitHub.GraphQL.Owner.Repositories.Page

            func authors(_ commits: GitHub.GraphQL.Commit.Authors) async throws(GitHub.Failure) -> GitHub.GraphQL.Commit.Authors.Answer

            func add(_ item: GitHub.GraphQL.Project.Addition) async throws(GitHub.Failure) -> GitHub.GraphQL.Project.Item
        }
    }
}

extension GitHub.GraphQL: HTTP.Interface {}
