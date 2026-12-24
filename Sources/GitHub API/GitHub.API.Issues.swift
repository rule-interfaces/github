public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHub.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Issues: Issues.Interface, Sendable {
        public protocol Interface {
            func comment(_ repository: GitHub.API.Repository.Slug, number: Int, _ note: GitHub.API.Issue.Note) async throws(GitHub.API.Failure)

            func update(_ repository: GitHub.API.Repository.Slug, number: Int, _ change: GitHub.API.Issue.Change) async throws(GitHub.API.Failure)

            func read(_ repository: GitHub.API.Repository.Slug, number: Int) async throws(GitHub.API.Failure) -> GitHub.API.Issue.Summary

            func open(_ repository: GitHub.API.Repository.Slug, _ issue: GitHub.API.Issue.Draft) async throws(GitHub.API.Failure) -> GitHub.API.Issue.Summary

            func comments(
                _ page: GitHub.API.Issue.Comments
            ) async throws(GitHub.API.Failure) -> GitHub.API.List<GitHub.API.Issue.Comments, GitHub.API.Issue.Comments.Entry>

            func list(
                _ page: GitHub.API.Issue.Listing
            ) async throws(GitHub.API.Failure) -> GitHub.API.List<GitHub.API.Issue.Listing, GitHub.API.Issue.Listing.Entry>
        }
    }
}

extension GitHub.API.Issues: HTTP.Interface {}
