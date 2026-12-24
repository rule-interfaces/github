extension GitHub.API {
    @frozen public struct Items<Item: GitHub.API.Listed>: Hashable, Sendable {
        public var items: [Item]

        public init(_ items: [Item]) {
            self.items = items
        }
    }
}
