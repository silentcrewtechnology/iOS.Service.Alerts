// The Swift Programming Language
// https://docs.swift.org/swift-book

import UIKit
import AlertExtensions

public final class AlertService {
    
    // MARK: - Private properties
    
	private var topVC: UIViewController? {
        // Обычно window = nil так как нет сторибордов
		UIApplication.shared.delegate?.window??.visibleViewController()
	}

	private var title = NSAttributedString(string: "")
	private var style: UIAlertController.Style = .alert
	private var message = NSAttributedString(string: "")
	private var actions = [UIAlertAction]()
	private var alert: UIAlertController?
    private var id: String?
    
    // MARK: - Public properties
	
	public var backgroundColor: UIColor = .black
	public var tintColor: UIColor = .red
    public var inVC: UIViewController?
    
    // MARK: - Life cycle 
	
	public init(
		backgroundColor: UIColor = .black,
		tintColor: UIColor = .red,
        inVC: UIViewController? = nil,
        id: String? = nil
	){
		self.backgroundColor = backgroundColor
		self.tintColor = tintColor
        self.inVC = inVC
        self.id = id
	}

	// MARK: - Default

	public func `default`(
        title: NSAttributedString,
        message: NSAttributedString,
        style: UIAlertController.Style = .alert,
        actionId: String? = nil,
        completion: @escaping () -> Void = {}
    ) {
		guard !isAlertPresent() else { return }
        
		self.title = title
		self.message = message
		self.style = style
        
        let alertAction = UIAlertAction(
            title: Constants.ok,
            style: .default,
            handler: { _ in
                completion()
            }
        )
        alertAction.isAccessibilityElement = true
        alertAction.accessibilityIdentifier = actionId
		actions.removeAll()
        actions.append(alertAction)
        
		alert = createAlert()
        presentAlert()
	}
    
    // MARK: - Error
    
    public func error(
        error: NSError,
        defaultErrorTitle: String? = nil,
        defaultErrorDescription: String? = nil,
        style: UIAlertController.Style = .alert,
        completion: @escaping () -> Void = {}
    ) {
        var errorTitle = ""
        var errorSubtitle = ""
        
        if error.localizedDescription.trimmingCharacters(in: CharacterSet.whitespacesAndNewlines).count > .zero {
            if let localizedFailureReason = error.localizedFailureReason {
                errorTitle = localizedFailureReason
            } else {
                errorTitle = Constants.error
            }
       
            errorSubtitle = error.localizedDescription
        } else {
            errorTitle = defaultErrorTitle ?? Constants.defaultErrorTitle
            errorSubtitle = defaultErrorDescription ?? Constants.defaultErrorDescription
        }
        
        self.default(
            title: NSAttributedString(string: errorTitle),
            message: NSAttributedString(string: errorSubtitle),
            style: style,
            completion: completion
        )
    }
	
	// MARK: - Warning
    
	public func warning(
        title: NSAttributedString,
        message: NSAttributedString,
        style: UIAlertController.Style = .alert
    ) {
		guard !isAlertPresent() else { return }
        
		self.title = title
		self.message = message
		self.style = style
		alert = createAlert()
        
        presentAlert()
	}
	
	// MARK: - TextField
    
	public func field(
        title: NSAttributedString,
        message: NSAttributedString,
        style: UIAlertController.Style = .alert,
        actionId: String? = nil,
        completion: @escaping ((String?) -> ()) = {_ in }
    ) {
		guard !isAlertPresent() else { return }
        
        self.title = title
        self.message = message
        self.style = style
        
        let alertAction = UIAlertAction(
            title: Constants.ok,
            style: .default,
            handler: { [weak self] _ in
                completion(self?.alert?.textFields?.first?.text)
            }
        )
        alertAction.isAccessibilityElement = true
        alertAction.accessibilityIdentifier = actionId
		actions.removeAll()
        actions.append(alertAction)
        
		alert = createAlert()
		alert?.addTextField(configurationHandler: nil)
        presentAlert()
	}
	
	// MARK: - Buttons
    
	public func buttons(
        buttons: AlertProtocol,
        completion: @escaping ((Int) -> ()) = { _ in }
    ) {
		guard !isAlertPresent() else { return }
        
        title = buttons.title
        message = buttons.message
        style = buttons.style
        
		actions.removeAll()
		for button in 0..<buttons.buttonsCount {
			let action = UIAlertAction(
				title: buttons.buttonsText[button],
				style: .default,
                handler: { alert in
                    completion(button)
                }
            )
            action.isAccessibilityElement = true
            action.accessibilityIdentifier = buttons.buttonsIds?[button]
            
			actions.append(action)
		}
        
		alert = createAlert()
        presentAlert()
	}
    
    // MARK: - Private methods

	private func presentAlert() {
        guard !isAlertPresent(), let alert = alert else {
			return
		}
        
        if let inVC = inVC {
            inVC.present(alert, animated: true)
        } else {
            topVC?.present(alert, animated: true)
        }
	}

	private func isAlertPresent() -> Bool {
        if let inVC = inVC {
            return inVC.navigationController?.topViewController is UIAlertController
        }
        
        if let topVC = topVC {
            return topVC is UIAlertController
        }

		return false
	}

	private func createAlert() -> UIAlertController {
		let alert = UIAlertController(
			title: "",
			message: "",
			preferredStyle: style
		)
		alert.setTitle(title: title)
		alert.setMessage(message: message)
		alert.view.tintColor = tintColor
		alert.view.subviews.first?.subviews.first?.subviews.first?.backgroundColor = backgroundColor
		actions.forEach { action in
			alert.addAction(action)
		}
        alert.view.isAccessibilityElement = true
        alert.view.accessibilityIdentifier = id
        
		return alert
	}
}

// MARK: - Constants

private enum Constants {
    static let defaultErrorTitle = "Что-то пошло не так"
    static let defaultErrorDescription = "Попробуйте повторить попытку позже"
    static let error = "Ошибка"
    static let ok = "Ok"
}
