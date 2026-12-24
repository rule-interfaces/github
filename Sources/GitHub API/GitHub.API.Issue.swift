public import Tagged

extension GitHub.API {
    public enum Issue {}
}

extension GitHub.API.Issue {
    public typealias Number = Tagged<GitHub.API.Issue, Int>
}
