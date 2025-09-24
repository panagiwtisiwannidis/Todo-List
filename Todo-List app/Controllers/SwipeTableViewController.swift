

import UIKit
import SwipeCellKit

class SwipeTableViewController: UITableViewController, SwipeTableViewCellDelegate {
    var palette: [UIColor] = [] 
    override func viewDidLoad() {
        super.viewDidLoad()

    }
    
    //TableView Datasource Methods
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell") as! SwipeTableViewCell
        
        cell.delegate = self
        
        return cell
    }
    func tableView(_ tableView: UITableView, editActionsForRowAt indexPath: IndexPath, for orientation: SwipeActionsOrientation) -> [SwipeAction]? {
        guard orientation == .right else { return nil }

        let deleteAction = SwipeAction(style: .destructive, title: "Delete") { action, indexPath in
            self.updateModel(at: indexPath)
            self.recalculatePalette()
            action.fulfill(with: .delete)
            DispatchQueue.main.async {
                self.repaintVisibleCells()
            }
        }

        // customize the action appearance
        deleteAction.image = UIImage(named: "delete-icon")

        return [deleteAction]
    }
    func tableView(_ tableView: UITableView, editActionsOptionsForRowAt indexPath: IndexPath, for orientation: SwipeActionsOrientation) -> SwipeOptions {
        var options = SwipeOptions()
        options.expansionStyle = .destructive
        return options
    }
    func updateModel(at indexPath: IndexPath){
        

    }
    func recalculatePalette() {
            
    }
    func repaintVisibleCells() {
        guard let visible = tableView.indexPathsForVisibleRows else { return }
        for ip in visible {
            if let cell = tableView.cellForRow(at: ip) as? SwipeTableViewCell,
                ip.row < palette.count {
                UIView.animate(withDuration: 0.25) {
                    cell.backgroundColor = self.palette[ip.row]
                }
            }
        }
    }
}


