import Git
import JSON

extension GitHub.API.Reading {
    static func object(_ text: String) throws(JSON.Error) -> Git.Object.ID {
        do throws(Git.Object.ID.Error) {
            return try Git.Object.ID(text)
        } catch {
            throw .typeMismatch(expected: "object id", got: text)
        }
    }

    static func branch(_ text: String) throws(JSON.Error) -> Git.Branch {
        do throws(Git.Branch.Error) {
            return try Git.Branch(text)
        } catch {
            throw .typeMismatch(expected: "branch name", got: text)
        }
    }

    static func ref(_ text: String) throws(JSON.Error) -> Git.Ref.Name {
        do throws(Git.Ref.Name.Error) {
            return try Git.Ref.Name(text)
        } catch {
            throw .typeMismatch(expected: "ref name", got: text)
        }
    }

    static func path(_ text: String) throws(JSON.Error) -> Git.Path {
        do throws(Git.Path.Error) {
            return try Git.Path(text)
        } catch {
            throw .typeMismatch(expected: "path in a repository", got: text)
        }
    }
}
