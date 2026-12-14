// Arguments that Danger Swift sends to Danger JS

public enum DangerJSArguments {
    /// Danger JS knows only the camel case form of these options.
    /// It ignores an unknown option and gives no warning.
    /// Thus `--fail-on-errors` has no effect and the exit code stays 0.
    static let optionAliases = [
        "--fail-on-errors": "--failOnErrors",
    ]

    /// Changes each known alias to the option name that Danger JS reads.
    public static func normalized(_ arguments: [String]) -> [String] {
        arguments.map { optionAliases[$0] ?? $0 }
    }
}
