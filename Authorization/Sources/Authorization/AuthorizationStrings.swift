import Foundation

enum Strings {
    static let loginPlaceholder = String(localized: "authorization.login_placeholder", bundle: .module)
    static let passwordPlaceholder = String(localized: "authorization.password_placeholder", bundle: .module)
    static let forgotPassword = String(localized: "authorization.forgot_password", bundle: .module)
    static let loading = String(localized: "authorization.loading", bundle: .module)
    static let `continue` = String(localized: "authorization.continue", bundle: .module)
    static let success = String(localized: "authorization.success", bundle: .module)

    enum Error {
        static let emailRequired = String(localized: "authorization.error.email_required", bundle: .module)
        static let passwordRequired = String(localized: "authorization.error.password_required", bundle: .module)
        static let invalidCredentials = String(localized: "authorization.error.invalid_credentials", bundle: .module)
    }

    enum Login {
        static let cta = String(localized: "authorization.login.cta", bundle: .module)
        static let signUpPrefix = String(localized: "authorization.login.signup_prefix", bundle: .module)
        static let signUpAction = String(localized: "authorization.login.signup_action", bundle: .module)
        static let signUpAlertTitle = String(localized: "authorization.login.signup_alert_title", bundle: .module)
        static let signUpAlertMessage = String(localized: "authorization.login.signup_alert_message", bundle: .module)
        static let signUpAlertButton = String(localized: "authorization.login.signup_alert_button", bundle: .module)
    }
}
