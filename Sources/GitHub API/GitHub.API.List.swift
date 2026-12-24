extension GitHub.API {
    @frozen public struct List<Request: GitHub.API.Paged, Item: GitHub.API.Listed>: Hashable, Sendable {
        public var items: [Item]
        public var next: GitHub.API.Page.Link?

        public init(items: [Item], next: GitHub.API.Page.Link? = nil) {
            self.items = items
            self.next = next
        }
    }
}
