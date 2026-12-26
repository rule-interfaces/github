public import GitHub
public import GitHub_Types_2
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionEvent: Hashable, Sendable, JSON.Coded {
        public var action: Swift.String
        public var discussion: GitHub.Discussion

        public init(action: Swift.String, discussion: GitHub.Discussion) {
            self.action = action
            self.discussion = discussion
        }
    }
}
