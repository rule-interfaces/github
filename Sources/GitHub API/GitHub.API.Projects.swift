public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHub.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            func add(_ item: GitHub.API.Project.Addition) async throws(GitHub.API.Failure) -> GitHub.API.Project.Item
        }
    }
}

extension GitHub.API.Projects: HTTP.Interface {}
