// The Swift Programming Language
// https://docs.swift.org/swift-book

import UIKit

public struct AlertButtons: AlertProtocol {
    
    // MARK: - Public properties
    
    public var style: UIAlertController.Style = .alert
    public var buttonsCount: Int = 0
    public var buttonsText: Array<String> = []
    public var title: NSAttributedString = .init(string: "")
    public var message: NSAttributedString = .init(string: "")
    public var buttonsIds: [String]? = nil
    
    // MARK: - Life cycle
    
    public init(
        style: UIAlertController.Style,
        buttonsCount: Int,
        buttonsText: Array<String>,
        title: NSAttributedString,
        message: NSAttributedString,
        buttonsIds: [String]? = nil
    ) {
        self.style = style
        self.buttonsCount = buttonsCount
        self.buttonsText = buttonsText
        self.title = title
        self.message = message
        self.buttonsIds = buttonsIds
    }
}
