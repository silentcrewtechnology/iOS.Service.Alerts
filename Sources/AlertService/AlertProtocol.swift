// The Swift Programming Language
// https://docs.swift.org/swift-book

import UIKit

public protocol AlertProtocol {
	
    var style: UIAlertController.Style { get set }
	var buttonsCount: Int { get }
	var buttonsText : Array<String> { get set }
    var title: NSAttributedString { get set }
    var message: NSAttributedString { get set }
    var buttonsIds: [String]? { get set }
}
