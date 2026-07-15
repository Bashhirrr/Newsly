//
//  AuthViewController.swift
//  Newsly
//

import UIKit

final class AuthViewController: UIViewController {
    private var isSignUp = false
    private let titleLabel = UILabel()
    private let segmentedControl = UISegmentedControl(items: ["Sign In", "Sign Up"])
    private let emailField = UITextField()
    private let passwordField = UITextField()
    private let continueButton = UIButton(type: .system)
    private let messageLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        navigationController?.setNavigationBarHidden(true, animated: false)
        setupViews()
    }

    private func setupViews() {
        titleLabel.text = "Newsly"
        titleLabel.font = .newslyBold(size: 42)
        titleLabel.textAlignment = .center

        segmentedControl.selectedSegmentIndex = 0
        segmentedControl.selectedSegmentTintColor = .newslyPrimary
        segmentedControl.setTitleTextAttributes([.foregroundColor: UIColor.white], for: .selected)
        segmentedControl.addTarget(self, action: #selector(modeChanged), for: .valueChanged)

        configure(field: emailField, placeholder: "Enter your email", keyboardType: .emailAddress)
        configure(field: passwordField, placeholder: "Enter your password", keyboardType: .default)
        passwordField.isSecureTextEntry = true

        continueButton.setTitle("Continue", for: .normal)
        continueButton.setTitleColor(.white, for: .normal)
        continueButton.titleLabel?.font = .newslyBold(size: 18)
        continueButton.backgroundColor = .newslyPrimary
        continueButton.layer.cornerRadius = 28
        continueButton.addTarget(self, action: #selector(continueTapped), for: .touchUpInside)

        messageLabel.text = "No backend connected. This demo signs you in locally."
        messageLabel.textColor = .secondaryLabel
        messageLabel.font = .newslyBody(size: 13)
        messageLabel.textAlignment = .center
        messageLabel.numberOfLines = 0

        let appleButton = socialButton(title: "Sign in with Apple", icon: "apple.logo", filled: true)
        let googleButton = socialButton(title: "Sign in with Google", icon: "g.circle", filled: false)
        appleButton.addTarget(self, action: #selector(skipAuth), for: .touchUpInside)
        googleButton.addTarget(self, action: #selector(skipAuth), for: .touchUpInside)

        let stack = UIStackView(arrangedSubviews: [
            titleLabel,
            segmentedControl,
            labeledField(title: "Email", field: emailField),
            labeledField(title: "Password", field: passwordField),
            continueButton,
            separatorLabel(),
            appleButton,
            googleButton,
            messageLabel
        ])
        stack.axis = .vertical
        stack.spacing = 18
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            continueButton.heightAnchor.constraint(equalToConstant: 58),
            appleButton.heightAnchor.constraint(equalToConstant: 56),
            googleButton.heightAnchor.constraint(equalToConstant: 56)
        ])
    }

    private func configure(field: UITextField, placeholder: String, keyboardType: UIKeyboardType) {
        field.placeholder = placeholder
        field.keyboardType = keyboardType
        field.autocapitalizationType = .none
        field.autocorrectionType = .no
        field.backgroundColor = .newslySubtle
        field.layer.cornerRadius = 24
        field.font = .newslyBody(size: 16)
        field.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 18, height: 1))
        field.leftViewMode = .always
        field.heightAnchor.constraint(equalToConstant: 56).isActive = true
    }

    private func labeledField(title: String, field: UITextField) -> UIView {
        let label = UILabel()
        label.text = title
        label.font = .newslyBold(size: 15)
        let stack = UIStackView(arrangedSubviews: [label, field])
        stack.axis = .vertical
        stack.spacing = 8
        return stack
    }

    private func separatorLabel() -> UILabel {
        let label = UILabel()
        label.text = "OR CONTINUE WITH"
        label.font = .newslyDetailsBold(size: 12)
        label.textColor = .secondaryLabel
        label.textAlignment = .center
        return label
    }

    private func socialButton(title: String, icon: String, filled: Bool) -> UIButton {
        var config = UIButton.Configuration.filled()
        config.title = title
        config.image = UIImage(systemName: icon)
        config.imagePadding = 10
        config.baseForegroundColor = filled ? .white : .newslyPrimary
        config.baseBackgroundColor = filled ? .newslyPrimary : .systemBackground
        let button = UIButton(configuration: config)
        button.layer.cornerRadius = 28
        button.layer.borderColor = UIColor.systemGray5.cgColor
        button.layer.borderWidth = filled ? 0 : 1
        return button
    }

    @objc private func modeChanged() {
        isSignUp = segmentedControl.selectedSegmentIndex == 1
        messageLabel.text = isSignUp ? "Create a local demo profile to continue." : "No backend connected. This demo signs you in locally."
    }

    @objc private func continueTapped() {
        let email = emailField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let password = passwordField.text ?? ""
        guard email.contains("@"), password.count >= 4 else {
            messageLabel.text = "Use any valid-looking email and a password with at least 4 characters."
            messageLabel.textColor = .systemRed
            return
        }
        skipAuth()
    }

    @objc private func skipAuth() {
        view.window?.rootViewController = RootTabBar()
        view.window?.makeKeyAndVisible()
    }
}
