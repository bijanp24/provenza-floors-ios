//
//  PickerTextField.swift
//  ProvenzaFloors
//
//  Created by Jordan Pourazari on 1/24/19.
//  Copyright © 2019 Codelikely. All rights reserved.
//

import Foundation
import UIKit

class PickerTextField : UITextField {
    
    override func caretRect(for position: UITextPosition) -> CGRect {
        return .zero
    }
    
    override func selectionRects(for range: UITextRange) -> [UITextSelectionRect] {
        return []
    }
    
    override func canPerformAction(_ action: Selector, withSender sender: Any?) -> Bool {
        UIMenuController.shared.isMenuVisible = false
        self.resignFirstResponder()
        return false
    }
    
}
