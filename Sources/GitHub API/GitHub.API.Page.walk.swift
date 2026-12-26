public import Operation
public import Operation_Walk

extension GitHub.API.Page {
    public static func walk<Element>(
        size: Size = .maximum,
        limit: Operation.Walk.Limit,
        _ read: (GitHub.API.Page) async throws(GitHub.Failure) -> Listed<Element>
    ) async throws(Either<GitHub.Failure, Operation.Walk.Error>) -> [Element] {
        var elements: [Element] = []
        var asked: Set<Int64> = []
        var current: Int64? = 1
        while let number = current {
            guard UInt(asked.count) < limit.pages else { throw .right(.pages) }
            guard asked.insert(number).inserted else { throw .right(.cycle) }
            let listed: Listed<Element>
            do throws(GitHub.Failure) {
                listed = try await read(.init(number: number, size: size))
            } catch {
                throw .left(error)
            }
            elements += listed.elements
            guard UInt(elements.count) <= limit.items else { throw .right(.items) }
            current = listed.next
        }
        return elements
    }

    public static func walk<Element, ID: Hashable>(
        size: Size = .maximum,
        limit: Operation.Walk.Limit,
        unique id: (Element) -> ID,
        _ read: (GitHub.API.Page) async throws(GitHub.Failure) -> Listed<Element>
    ) async throws(Either<GitHub.Failure, Operation.Walk.Error>) -> [Element] {
        var seen: Set<ID> = []
        return try await walk(size: size, limit: limit, read).filter { seen.insert(id($0)).inserted }
    }
}
