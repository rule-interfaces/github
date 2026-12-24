public import Tagged

extension GitHub.API {
    public enum Branch {}
}

extension GitHub.API.Branch {
    public typealias Name = Tagged<GitHub.API.Branch, String>
}
