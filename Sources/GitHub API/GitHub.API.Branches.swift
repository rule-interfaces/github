public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHub.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Branches: Branches.Interface, Sendable {
        public protocol Interface {
            func list(
                _ page: GitHub.API.Branch.Page
            ) async throws(GitHub.API.Failure) -> GitHub.API.List<GitHub.API.Branch.Page, GitHub.API.Branch.Summary>

            func head(_ repository: GitHub.API.Repository.Slug, name: GitHub.API.Branch.Name) async throws(GitHub.API.Failure) -> GitHub.API.Branch.Head

            func compare(_ comparison: GitHub.API.Branch.Compare) async throws(GitHub.API.Failure) -> GitHub.API.Branch.Comparison

            func delete(_ repository: GitHub.API.Repository.Slug, name: GitHub.API.Branch.Name) async throws(GitHub.API.Failure)
        }
    }
}

extension GitHub.API.Branches: HTTP.Interface {}
