extension GitHub.API.Page {
    @frozen public struct Link: Hashable, Sendable {
        public let number: GitHub.API.Page.Number
        public let size: GitHub.API.Page.Size?

        public init(number: GitHub.API.Page.Number, size: GitHub.API.Page.Size? = nil) {
            self.number = number
            self.size = size
        }
    }
}
