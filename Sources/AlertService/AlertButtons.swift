// The Swift Programming Language
// https://docs.swift.org/swift-book

import UIKit

public struct AlertButtons: AlertProtocol {
    
    public var style: UIAlertController.Style = .alert
    public var buttonsCount: Int = 0
    public var buttonsText: Array<String> = []
    public var title: NSAttributedString = .init(string: "")
    public var message: NSAttributedString = .init(string: "")
}
