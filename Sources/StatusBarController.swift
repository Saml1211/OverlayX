import Cocoa

class StatusBarController {
    private var statusItem: NSStatusItem
    weak var appDelegate: AppDelegate?
    
    init() {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        
        if let button = statusItem.button {
            button.image = NSImage(systemSymbolName: "scope", accessibilityDescription: "OverlayX")
        }
        
        setupMenu()
    }
    
    private func setupMenu() {
        let menu = NSMenu()
        
        menu.addItem(NSMenuItem(title: "Toggle Overlay (⌘⇧X)", action: #selector(toggleOverlay(_:)), keyEquivalent: "X"))
        menu.addItem(NSMenuItem(title: "High Contrast Mode (⌘⇧H)", action: #selector(toggleHighContrast(_:)), keyEquivalent: "H"))
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "About OverlayX...", action: #selector(openPreferences(_:)), keyEquivalent: ","))
        menu.addItem(NSMenuItem(title: "Help", action: #selector(openHelp(_:)), keyEquivalent: "?"))
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "Quit OverlayX", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q"))
        
        // Configure keyboard shortcuts
        if let toggleItem = menu.items.first {
            toggleItem.keyEquivalentModifierMask = [.command, .shift]
        }
        if let contrastItem = menu.items[safe: 1] {
            contrastItem.keyEquivalentModifierMask = [.command, .shift]
        }
        
        statusItem.menu = menu
    }
    
    @objc private func toggleOverlay(_ sender: NSMenuItem) {
        guard let appDelegate = appDelegate else { return }
        let newState = !appDelegate.overlayEnabled
        appDelegate.toggleOverlay(enabled: newState)
        sender.state = newState ? .on : .off
    }

    @objc private func toggleHighContrast(_ sender: NSMenuItem) {
        guard let appDelegate = appDelegate else { return }
        let newState = !appDelegate.highContrastEnabled
        appDelegate.toggleHighContrast(enabled: newState)
        sender.state = newState ? .on : .off
    }
    
    @objc private func openPreferences(_ sender: Any?) {
        appDelegate?.openPreferences()
    }
    
    @objc private func openHelp(_ sender: Any?) {
        if let url = URL(string: "https://github.com/Saml1211/overlayx#usage") {
            NSWorkspace.shared.open(url)
        }
    }
}

// Helper extension for safe array access
extension Array {
    subscript(safe index: Index) -> Element? {
        return indices.contains(index) ? self[index] : nil
    }
} 