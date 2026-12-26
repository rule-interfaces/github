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
}
