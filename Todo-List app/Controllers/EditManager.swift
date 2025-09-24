

import Foundation
import UIKit

extension UIViewController {
    func showEditPopup(title: String,
                       initialText: String?,
                       onSave: @escaping (String) -> Void) {
        
        var textField = UITextField()
        let alert = UIAlertController(title: title, message: nil, preferredStyle: .alert)
        
        alert.addTextField { field in
            textField = field
            field.text = initialText
            field.clearButtonMode = .whileEditing
        }
        
        let saveAction = UIAlertAction(title: "Save", style: .default) { _ in
            if let newText = textField.text, !newText.isEmpty {
                onSave(newText)
            }
        }
        
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler: nil)
        
        alert.addAction(saveAction)
        alert.addAction(cancelAction)
        
        present(alert, animated: true)
    }
}
