import Cocoa
import ApplicationServices

@main
class AppDelegate: NSObject, NSApplicationDelegate {
    private var overlayWindow: NSWindow?
    private var crosshairView: CrosshairView?
    private var mouseLocationTimer: Timer?
    private var statusBarController: StatusBarController?
    private var isOverlayEnabled = true
    private var isHighContrastEnabled = false
    private var displayObserver: NSObjectProtocol?
    
    func applicationDidFinishLaunching(_ notification: Notification) {
        Logger.info("OverlayX starting...")
        checkAccessibilityPermissions()
        setupStatusBar()
        setupOverlayWindow()
        startTrackingMouse()
        observeDisplayChanges()
        Logger.info("OverlayX initialized successfully")
    }

    private func checkAccessibilityPermissions() {
        let trusted = AXIsProcessTrusted()
        if !trusted {
            Logger.error("Accessibility permissions not granted")
            showPermissionAlert()
        }
    }

    private func showPermissionAlert() {
        let alert = NSAlert()
        alert.messageText = "Accessibility Permission Required"
        alert.informativeText = """
        OverlayX needs Accessibility permission to track mouse position across all applications.

        Please grant permission in:
        System Settings → Privacy & Security → Accessibility

        Then restart OverlayX.
        """
        alert.alertStyle = .warning
        alert.addButton(withTitle: "Open System Settings")
        alert.addButton(withTitle: "Quit")

        let response = alert.runModal()
        if response == .alertFirstButtonReturn {
            // Open System Settings to Accessibility pane
            if let url = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility") {
                NSWorkspace.shared.open(url)
            }
        }
        NSApp.terminate(nil)
    }
    
    private func setupStatusBar() {
        statusBarController = StatusBarController()
        statusBarController?.appDelegate = self
    }
    
    private func setupOverlayWindow() {
        // Ensure we have at least one screen available
        guard let screen = NSScreen.main ?? NSScreen.screens.first else {
            Logger.error("No displays detected")
            return
        }

        let frame = screen.frame

        overlayWindow = NSWindow(
            contentRect: frame,
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )

        guard let overlayWindow = overlayWindow else {
            Logger.error("Failed to create overlay window")
            return
        }

        // Configure window to be transparent overlay that stays on top
        overlayWindow.level = .floating              // Stays above most windows
        overlayWindow.backgroundColor = .clear       // Transparent background
        overlayWindow.isOpaque = false              // Allows transparency
        overlayWindow.hasShadow = false             // No shadow for clean overlay
        overlayWindow.ignoresMouseEvents = true     // Click-through functionality
        overlayWindow.collectionBehavior = [.canJoinAllSpaces, .stationary] // Visible on all spaces, doesn't move

        crosshairView = CrosshairView(frame: frame)
        overlayWindow.contentView = crosshairView

        if isOverlayEnabled {
            overlayWindow.makeKeyAndOrderFront(nil)
        }
    }
    
    private func startTrackingMouse() {
        // Poll mouse position at 60fps for smooth crosshair movement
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
    
    /// Handles display configuration changes (resolution, arrangement, connection/disconnection)
    /// Updates overlay window to cover the entire screen with correct dimensions
    private func handleDisplayConfigurationChange() {
        Logger.info("Display configuration changed, updating overlay")
        guard let screen = NSScreen.main ?? NSScreen.screens.first else {
            Logger.error("No displays available after configuration change")
            return
        }

        // Resize overlay to match new screen dimensions
        overlayWindow?.setFrame(screen.frame, display: true)
        crosshairView?.frame = screen.frame
    }

    // MARK: - Public Methods

    var overlayEnabled: Bool {
        return isOverlayEnabled
    }

    var highContrastEnabled: Bool {
        return isHighContrastEnabled
    }

    func toggleOverlay(enabled: Bool) {
        isOverlayEnabled = enabled
        if enabled {
            overlayWindow?.makeKeyAndOrderFront(nil)
        } else {
            overlayWindow?.orderOut(nil)
        }
    }

    func toggleHighContrast(enabled: Bool) {
        isHighContrastEnabled = enabled
        crosshairView?.setHighContrastMode(enabled: enabled)
    }
    
    func openPreferences() {
        // Shows the About panel (preferences UI not implemented per YAGNI)
        NSApp.sendAction(#selector(NSApplication.orderFrontStandardAboutPanel(_:)), to: nil, from: nil)
    }
    
    func applicationWillTerminate(_ notification: Notification) {
        Logger.info("OverlayX shutting down")
        mouseLocationTimer?.invalidate()
        if let observer = displayObserver {
            NotificationCenter.default.removeObserver(observer)
        }
    }
} 