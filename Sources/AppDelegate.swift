import Cocoa

@main
class AppDelegate: NSObject, NSApplicationDelegate {
    private var overlayWindow: NSWindow?
    private var crosshairView: CrosshairView?
    private var mouseLocationTimer: Timer?
    private var statusBarController: StatusBarController?
    private var isOverlayEnabled = true
    private var displayObserver: NSObjectProtocol?
    
    func applicationDidFinishLaunching(_ notification: Notification) {
        setupStatusBar()
        setupOverlayWindow()
        startTrackingMouse()
        observeDisplayChanges()
        registerGlobalHotKeys()
    }
    
    private func setupStatusBar() {
        statusBarController = StatusBarController()
        statusBarController?.appDelegate = self
    }
    
    private func setupOverlayWindow() {
        let screen = NSScreen.main ?? NSScreen.screens[0]
        let frame = screen.frame
        
        overlayWindow = NSWindow(
            contentRect: frame,
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )
        
        guard let overlayWindow = overlayWindow else { return }
        
        overlayWindow.level = .floating
        overlayWindow.backgroundColor = .clear
        overlayWindow.isOpaque = false
        overlayWindow.hasShadow = false
        overlayWindow.ignoresMouseEvents = true
        overlayWindow.collectionBehavior = [.canJoinAllSpaces, .stationary]
        
        crosshairView = CrosshairView(frame: frame)
        overlayWindow.contentView = crosshairView
        
        if isOverlayEnabled {
            overlayWindow.makeKeyAndOrderFront(nil)
        }
    }
    
    private func startTrackingMouse() {
        mouseLocationTimer = Timer.scheduledTimer(withTimeInterval: 1.0/60.0, repeats: true) { [weak self] _ in
            guard let self = self,
                  let crosshairView = self.crosshairView,
                  self.isOverlayEnabled else { return }
            
            let mouseLocation = NSEvent.mouseLocation
            crosshairView.updateCrosshairPosition(mouseLocation)
        }
    }
    
    private func observeDisplayChanges() {
        displayObserver = NotificationCenter.default.addObserver(
            forName: NSApplication.didChangeScreenParametersNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            self?.handleDisplayConfigurationChange()
        }
    }
    
    private func handleDisplayConfigurationChange() {
        // Update window frame for new display configuration
        let screen = NSScreen.main ?? NSScreen.screens[0]
        overlayWindow?.setFrame(screen.frame, display: true)
        crosshairView?.frame = screen.frame
    }
    
    private func registerGlobalHotKeys() {
        // Note: In a production app, you'd want to register these through the OS
        // and handle them properly. This is a simplified version.
    }
    
    // MARK: - Public Methods
    
    func toggleOverlay(enabled: Bool) {
        isOverlayEnabled = enabled
        if enabled {
            overlayWindow?.makeKeyAndOrderFront(nil)
        } else {
            overlayWindow?.orderOut(nil)
        }
    }
    
    func toggleHighContrast(enabled: Bool) {
        crosshairView?.setHighContrastMode(enabled: enabled)
    }
    
    func openPreferences() {
        // In a production app, you'd implement a proper preferences window
        NSApp.sendAction(#selector(NSApplication.orderFrontStandardAboutPanel(_:)), to: nil, from: nil)
    }
    
    func applicationWillTerminate(_ notification: Notification) {
        mouseLocationTimer?.invalidate()
        if let observer = displayObserver {
            NotificationCenter.default.removeObserver(observer)
        }
    }
} 