//
//  CreateAccountViewController.swift
//  habit tracker
//
//  Created by Akhmed Mongush on 29/03/2026.
//

import UIKit

class CreateAccountViewController: UIViewController {
    private let icon = UIImageView()
    private let nameTextField = UITextField()
    private let emailTextField = UITextField()
    private let passwordTextField = UITextField()
    private let confirmPasswordTextField = UITextField()
    private let signUpButton = UIButton()
    private let alreadyHaveAccountButton = UIButton()
    private let loadingIndicator = UIActivityIndicatorView(style: .medium)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewProperties()
        setupSubviews()
        setupConstraints()
        setupKeyboardHandling()
        setupTapToDismiss()
    }
    
    private func setupViewProperties() {
        view.backgroundColor = .systemBackground
        title = "Create Account"
        navigationController?.navigationBar.prefersLargeTitles = true
    }
    
    private func setupSubviews() {
        icon.translatesAutoresizingMaskIntoConstraints = false
        icon.image = UIImage(named: "app_logo")
        icon.tintColor = .label
        icon.contentMode = .scaleAspectFit
        
        nameTextField.translatesAutoresizingMaskIntoConstraints = false
        nameTextField.placeholder = "Full name"
        nameTextField.borderStyle = .roundedRect
        nameTextField.autocapitalizationType = .words
        nameTextField.autocorrectionType = .no
        nameTextField.returnKeyType = .next
        nameTextField.clearButtonMode = .whileEditing
        nameTextField.delegate = self
        nameTextField.backgroundColor = .secondarySystemBackground
        nameTextField.textColor = .label
        nameTextField.attributedPlaceholder = NSAttributedString(string: "Full name", attributes: [NSAttributedString.Key.foregroundColor: UIColor.secondaryLabel])
        nameTextField.layer.borderColor = UIColor.separator.cgColor
        nameTextField.layer.borderWidth = 0.5
        nameTextField.layer.cornerRadius = 10
        
        let nameIcon = UIImageView(image: UIImage(systemName: "person"))
        nameIcon.tintColor = .secondaryLabel
        nameIcon.frame = CGRect(x: 8, y: 0, width: 20, height: 20)
        nameIcon.contentMode = .scaleAspectFit
        let nameIconContainer = UIView(frame: CGRect(x: 0, y: 0, width: 36, height: 20))
        nameIconContainer.addSubview(nameIcon)
        nameTextField.leftView = nameIconContainer
        nameTextField.leftViewMode = .always
        
        emailTextField.translatesAutoresizingMaskIntoConstraints = false
        emailTextField.placeholder = "Email address"
        emailTextField.borderStyle = .roundedRect
        emailTextField.keyboardType = .emailAddress
        emailTextField.autocapitalizationType = .none
        emailTextField.autocorrectionType = .no
        emailTextField.returnKeyType = .next
        emailTextField.clearButtonMode = .whileEditing
        emailTextField.delegate = self
        emailTextField.backgroundColor = .secondarySystemBackground
        emailTextField.textColor = .label
        emailTextField.attributedPlaceholder = NSAttributedString(string: "Email address", attributes: [NSAttributedString.Key.foregroundColor: UIColor.secondaryLabel])
        emailTextField.layer.borderColor = UIColor.separator.cgColor
        emailTextField.layer.borderWidth = 0.5
        emailTextField.layer.cornerRadius = 10
        
        let emailIcon = UIImageView(image: UIImage(systemName: "envelope"))
        emailIcon.tintColor = .secondaryLabel
        emailIcon.frame = CGRect(x: 8, y: 0, width: 20, height: 20)
        emailIcon.contentMode = .scaleAspectFit
        let emailIconContainer = UIView(frame: CGRect(x: 0, y: 0, width: 36, height: 20))
        emailIconContainer.addSubview(emailIcon)
        emailTextField.leftView = emailIconContainer
        emailTextField.leftViewMode = .always
        
        passwordTextField.translatesAutoresizingMaskIntoConstraints = false
        passwordTextField.placeholder = "Password"
        passwordTextField.borderStyle = .roundedRect
        passwordTextField.isSecureTextEntry = true
        passwordTextField.returnKeyType = .next
        passwordTextField.clearButtonMode = .whileEditing
        passwordTextField.delegate = self
        passwordTextField.backgroundColor = .secondarySystemBackground
        passwordTextField.textColor = .label
        passwordTextField.attributedPlaceholder = NSAttributedString(string: "Password", attributes: [NSAttributedString.Key.foregroundColor: UIColor.secondaryLabel])
        passwordTextField.layer.borderColor = UIColor.separator.cgColor
        passwordTextField.layer.borderWidth = 0.5
        passwordTextField.layer.cornerRadius = 10
        
        let passwordIcon = UIImageView(image: UIImage(systemName: "lock"))
        passwordIcon.tintColor = .secondaryLabel
        passwordIcon.frame = CGRect(x: 8, y: 0, width: 20, height: 20)
        passwordIcon.contentMode = .scaleAspectFit
        let passwordIconContainer = UIView(frame: CGRect(x: 0, y: 0, width: 36, height: 20))
        passwordIconContainer.addSubview(passwordIcon)
        passwordTextField.leftView = passwordIconContainer
        passwordTextField.leftViewMode = .always
        
        confirmPasswordTextField.translatesAutoresizingMaskIntoConstraints = false
        confirmPasswordTextField.placeholder = "Confirm password"
        confirmPasswordTextField.borderStyle = .roundedRect
        confirmPasswordTextField.isSecureTextEntry = true
        confirmPasswordTextField.returnKeyType = .done
        confirmPasswordTextField.clearButtonMode = .whileEditing
        confirmPasswordTextField.delegate = self
        confirmPasswordTextField.backgroundColor = .secondarySystemBackground
        confirmPasswordTextField.textColor = .label
        confirmPasswordTextField.attributedPlaceholder = NSAttributedString(string: "Confirm password", attributes: [NSAttributedString.Key.foregroundColor: UIColor.secondaryLabel])
        confirmPasswordTextField.layer.borderColor = UIColor.separator.cgColor
        confirmPasswordTextField.layer.borderWidth = 0.5
        confirmPasswordTextField.layer.cornerRadius = 10
        
        let confirmIcon = UIImageView(image: UIImage(systemName: "checkmark.shield"))
        confirmIcon.tintColor = .secondaryLabel
        confirmIcon.frame = CGRect(x: 8, y: 0, width: 20, height: 20)
        confirmIcon.contentMode = .scaleAspectFit
        let confirmIconContainer = UIView(frame: CGRect(x: 0, y: 0, width: 36, height: 20))
        confirmIconContainer.addSubview(confirmIcon)
        confirmPasswordTextField.leftView = confirmIconContainer
        confirmPasswordTextField.leftViewMode = .always
        
        signUpButton.translatesAutoresizingMaskIntoConstraints = false
        signUpButton.setTitle("Create Account", for: .normal)
        signUpButton.setTitleColor(.white, for: .normal)
        signUpButton.titleLabel?.font = .systemFont(ofSize: 17, weight: .semibold)
        signUpButton.backgroundColor = .label
        signUpButton.layer.cornerRadius = 12
        signUpButton.layer.shadowColor = UIColor.black.cgColor
        signUpButton.layer.shadowOffset = CGSize(width: 0, height: 2)
        signUpButton.layer.shadowOpacity = 0.1
        signUpButton.layer.shadowRadius = 4
        signUpButton.addTarget(self, action: #selector(signUpButtonTapped), for: .touchUpInside)
        
        alreadyHaveAccountButton.translatesAutoresizingMaskIntoConstraints = false
        alreadyHaveAccountButton.setTitle("Already have an account? Sign In", for: .normal)
        alreadyHaveAccountButton.setTitleColor(.label, for: .normal)
        alreadyHaveAccountButton.titleLabel?.font = .systemFont(ofSize: 15)
        alreadyHaveAccountButton.addTarget(self, action: #selector(alreadyHaveAccountButtonTapped), for: .touchUpInside)
        
        loadingIndicator.translatesAutoresizingMaskIntoConstraints = false
        loadingIndicator.hidesWhenStopped = true
        loadingIndicator.color = .white
        
        view.addSubview(icon)
        view.addSubview(nameTextField)
        view.addSubview(emailTextField)
        view.addSubview(passwordTextField)
        view.addSubview(confirmPasswordTextField)
        view.addSubview(signUpButton)
        view.addSubview(alreadyHaveAccountButton)
        signUpButton.addSubview(loadingIndicator)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            icon.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            icon.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            icon.widthAnchor.constraint(equalToConstant: 80),
            icon.heightAnchor.constraint(equalToConstant: 80),
            
            nameTextField.topAnchor.constraint(equalTo: icon.bottomAnchor, constant: 40),
            nameTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            nameTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            nameTextField.heightAnchor.constraint(equalToConstant: 50),
            
            emailTextField.topAnchor.constraint(equalTo: nameTextField.bottomAnchor, constant: 16),
            emailTextField.leadingAnchor.constraint(equalTo: nameTextField.leadingAnchor),
            emailTextField.trailingAnchor.constraint(equalTo: nameTextField.trailingAnchor),
            emailTextField.heightAnchor.constraint(equalToConstant: 50),
            
            passwordTextField.topAnchor.constraint(equalTo: emailTextField.bottomAnchor, constant: 16),
            passwordTextField.leadingAnchor.constraint(equalTo: emailTextField.leadingAnchor),
            passwordTextField.trailingAnchor.constraint(equalTo: emailTextField.trailingAnchor),
            passwordTextField.heightAnchor.constraint(equalToConstant: 50),
            
            confirmPasswordTextField.topAnchor.constraint(equalTo: passwordTextField.bottomAnchor, constant: 16),
            confirmPasswordTextField.leadingAnchor.constraint(equalTo: passwordTextField.leadingAnchor),
            confirmPasswordTextField.trailingAnchor.constraint(equalTo: passwordTextField.trailingAnchor),
            confirmPasswordTextField.heightAnchor.constraint(equalToConstant: 50),
            
            signUpButton.topAnchor.constraint(equalTo: confirmPasswordTextField.bottomAnchor, constant: 30),
            signUpButton.leadingAnchor.constraint(equalTo: confirmPasswordTextField.leadingAnchor),
            signUpButton.trailingAnchor.constraint(equalTo: confirmPasswordTextField.trailingAnchor),
            signUpButton.heightAnchor.constraint(equalToConstant: 52),
            
            alreadyHaveAccountButton.topAnchor.constraint(equalTo: signUpButton.bottomAnchor, constant: 16),
            alreadyHaveAccountButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            alreadyHaveAccountButton.heightAnchor.constraint(equalToConstant: 44),
            
            loadingIndicator.centerXAnchor.constraint(equalTo: signUpButton.centerXAnchor),
            loadingIndicator.centerYAnchor.constraint(equalTo: signUpButton.centerYAnchor),
        ])
    }
    
    private func setupKeyboardHandling() {
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    private func setupTapToDismiss() {
        let tapGesture = UITapGestureRecognizer(target: view, action: #selector(UIView.endEditing))
        view.addGestureRecognizer(tapGesture)
    }
    
    @objc private func keyboardWillShow(notification: NSNotification) {
        if let keyboardSize = (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue {
            if view.frame.origin.y == 0 {
                view.frame.origin.y -= min(keyboardSize.height * 0.3, 50)
            }
        }
    }
    
    @objc private func keyboardWillHide(notification: NSNotification) {
        view.frame.origin.y = 0
    }
    
    @objc private func signUpButtonTapped() {
        guard let name = nameTextField.text, !name.isEmpty else {
            showAlert(title: "Name Required", message: "Please enter your full name")
            nameTextField.becomeFirstResponder()
            return
        }
        
        guard let email = emailTextField.text, !email.isEmpty else {
            showAlert(title: "Email Required", message: "Please enter your email address")
            emailTextField.becomeFirstResponder()
            return
        }
        
        guard isValidEmail(email) else {
            showAlert(title: "Invalid Email", message: "Please enter a valid email address")
            emailTextField.becomeFirstResponder()
            return
        }
        
        guard let password = passwordTextField.text, !password.isEmpty else {
            showAlert(title: "Password Required", message: "Please enter a password")
            passwordTextField.becomeFirstResponder()
            return
        }
        
        guard password.count >= 6 else {
            showAlert(title: "Password Too Short", message: "Password must be at least 6 characters")
            passwordTextField.becomeFirstResponder()
            return
        }
        
        guard let confirmPassword = confirmPasswordTextField.text, confirmPassword == password else {
            showAlert(title: "Passwords Don't Match", message: "Please make sure your passwords match")
            confirmPasswordTextField.becomeFirstResponder()
            return
        }
        
        signUpButton.setTitle("", for: .normal)
        loadingIndicator.startAnimating()
        signUpButton.isEnabled = false
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            self.loadingIndicator.stopAnimating()
            self.signUpButton.setTitle("Create Account", for: .normal)
            self.signUpButton.isEnabled = true
            
            let homepageVC = HomepageViewController()
            self.navigationController?.pushViewController(homepageVC, animated: true)
        }
    }
    
    @objc private func alreadyHaveAccountButtonTapped() {
        navigationController?.popViewController(animated: true)
    }
    
    private func isValidEmail(_ email: String) -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPred = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        return emailPred.evaluate(with: email)
    }
    
    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

extension CreateAccountViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        switch textField {
        case nameTextField:
            emailTextField.becomeFirstResponder()
        case emailTextField:
            passwordTextField.becomeFirstResponder()
        case passwordTextField:
            confirmPasswordTextField.becomeFirstResponder()
        default:
            textField.resignFirstResponder()
            signUpButtonTapped()
        }
        return true
    }
}
