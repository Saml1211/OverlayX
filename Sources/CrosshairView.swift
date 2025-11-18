import Cocoa

class CrosshairView: NSView {
    private var crosshairPosition: NSPoint = .zero
    private let baseCrosshairSize: CGFloat = 20.0
    private let baseLineWidth: CGFloat = 2.0
    private let highContrastMultiplier: CGFloat = 1.5

    private var crosshairSize: CGFloat = 20.0
    private var lineWidth: CGFloat = 2.0
    private var isHighContrastMode = false

    private var normalColor = NSColor.red.withAlphaComponent(0.8)
    private var highContrastColor = NSColor.red

    private var currentColor: NSColor {
        return isHighContrastMode ? highContrastColor : normalColor
    }
    
    override init(frame: NSRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }
    
    private func setupView() {
        wantsLayer = true
        layer?.backgroundColor = .clear
        updateScaling()
    }
    
    /// Updates crosshair size and line width based on display's DPI scaling
    /// Called when backing properties change (e.g., moving between Retina and non-Retina displays)
    private func updateScaling() {
        guard let screen = window?.screen ?? NSScreen.main else { return }
        let scale = screen.backingScaleFactor

        // Scale crosshair size and line width for consistent appearance across displays
        crosshairSize = baseCrosshairSize * scale
        lineWidth = calculateLineWidth(for: scale)

        needsDisplay = true
    }

    /// Calculates line width accounting for both DPI scaling and high contrast mode
    private func calculateLineWidth(for scale: CGFloat) -> CGFloat {
        let scaledWidth = baseLineWidth * scale
        return isHighContrastMode ? scaledWidth * highContrastMultiplier : scaledWidth
    }

    func setHighContrastMode(enabled: Bool) {
        isHighContrastMode = enabled
        let scale = window?.screen?.backingScaleFactor ?? 1.0
        lineWidth = calculateLineWidth(for: scale)
        needsDisplay = true
    }
    
    /// Updates crosshair position from screen coordinates
    /// Performs coordinate space transformation: screen → window → view
    /// This ensures correct positioning across multiple displays with different origins
    func updateCrosshairPosition(_ screenPosition: NSPoint) {
        // NSEvent.mouseLocation returns screen coordinates (origin at bottom-left of main screen)
        let windowPosition = window?.convertPoint(fromScreen: screenPosition) ?? screenPosition
        // Convert to view coordinates for drawing
        crosshairPosition = convert(windowPosition, from: nil)
        needsDisplay = true
    }
    
    override func viewDidChangeBackingProperties() {
        super.viewDidChangeBackingProperties()
        updateScaling()
    }
    
    override func draw(_ dirtyRect: NSRect) {
        super.draw(dirtyRect)

        guard let context = NSGraphicsContext.current?.cgContext else { return }

        context.setLineWidth(lineWidth)
        context.setStrokeColor(currentColor.cgColor)

        if isHighContrastMode {
            // Add shadow for glow effect to improve visibility
            context.setShadow(offset: .zero, blur: lineWidth * 2, color: currentColor.cgColor)
        }
        
        // Draw vertical line
        context.move(to: CGPoint(x: crosshairPosition.x, y: crosshairPosition.y - crosshairSize))
        context.addLine(to: CGPoint(x: crosshairPosition.x, y: crosshairPosition.y + crosshairSize))
        
        // Draw horizontal line
        context.move(to: CGPoint(x: crosshairPosition.x - crosshairSize, y: crosshairPosition.y))
        context.addLine(to: CGPoint(x: crosshairPosition.x + crosshairSize, y: crosshairPosition.y))
        
        if isHighContrastMode {
            // Draw center dot in high contrast mode
            let dotSize = lineWidth
            context.addEllipse(in: CGRect(
                x: crosshairPosition.x - dotSize/2,
                y: crosshairPosition.y - dotSize/2,
                width: dotSize,
                height: dotSize
            ))
        }
        
        context.strokePath()
    }
} 