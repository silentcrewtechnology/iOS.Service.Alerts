// The Swift Programming Language
// https://docs.swift.org/swift-book

import UIKit

public extension UIWindow {
	func visibleViewController() -> UIViewController? {
		if let rootViewController: UIViewController = rootViewController {
			return UIWindow.getVisibleViewControllerFrom(with: rootViewController)
		}
		return nil
	}
	
	private static func getVisibleViewControllerFrom(with viewController: UIViewController) -> UIViewController {
		if let navigationController = viewController as? UINavigationController,
		   let visibleController = navigationController.visibleViewController
		{
			return UIWindow.getVisibleViewControllerFrom(with: visibleController)
		} else if let tabBarController = viewController as? UITabBarController,
				  let selectedTabController = tabBarController.selectedViewController
		{
			return UIWindow.getVisibleViewControllerFrom(with: selectedTabController)
		} else {
			if let presentedViewController = viewController.presentedViewController {
				return UIWindow.getVisibleViewControllerFrom(with: presentedViewController)
			} else {
				return viewController
			}
		}
	}
}

public extension UIAlertController {
	
	//Set background color of UIAlertController
	func setBackgroundColor(color: UIColor) {
		if let bgView = self.view.subviews.first,
		   let groupView = bgView.subviews.first,
		   let contentView = groupView.subviews.first {
			contentView.backgroundColor = color
		}
	}
	
	//Set title font and title color
	func setTitle(title: NSAttributedString) {
		self.setValue(title, forKey: "attributedTitle")
	}
	
	//Set message font and message color
	func setMessage(message: NSAttributedString) {
		self.setValue(message, forKey: "attributedMessage")
	}
	
	//Set tint color of UIAlertController
	func setTint(color: UIColor) {
		self.view.tintColor = color
	}
}

//	func visibleViewController() -> UIViewController? {
//		if let rootViewController: UIViewController = rootViewController {
//			return UIApplication.shared.delegate?.window??.topVC(with: rootViewController)
//		}
//		return nil
//	}
//
//	private func topVC(with viewController: UIViewController) -> UIViewController {
//		if let visibleController = topNavigationController() {
//			return self.topVC(with: visibleController)
//		} else if let selectedTabController = topTabBarController() {
//			return self.topVC(with: selectedTabController)
//		} else {
//			if let presentedViewController = topPresentedViewController() {
//				return self.topVC(with: presentedViewController)
//			} else {
//				return viewController
//			}
//		}
//	}
//
//	private func topTabBarController() -> UIViewController? {
//		let tabBarController = rootViewController as? UITabBarController
//		let selectedTabController = tabBarController?.selectedViewController
//		return selectedTabController
//	}
//
//	private func topNavigationController() -> UIViewController? {
//		let navigationController = rootViewController as? UINavigationController
//		let visibleController = navigationController?.visibleViewController
//		return visibleController
//	}
//
//	private func topPresentedViewController() -> UIViewController? {
//		let presentedViewController = rootViewController?.presentedViewController
//		return presentedViewController
//	}
