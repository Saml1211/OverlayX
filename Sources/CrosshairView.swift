import Cocoa

class CrosshairView: NSView {
    private var crosshairPosition: NSPoint = .zero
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
    
    private func updateScaling() {
        guard let screen = window?.screen ?? NSScreen.main else { return }
        let scale = screen.backingScaleFactor
        
        // Adjust size based on DPI scaling
        crosshairSize = 20.0 * scale
        lineWidth = 2.0 * scale
        
        needsDisplay = true
    }
    
    func setHighContrastMode(enabled: Bool) {
        isHighContrastMode = enabled
        if enabled {
            lineWidth *= 1.5 // Thicker lines in high contrast mode
        } else {
            lineWidth = 2.0 * (window?.screen?.backingScaleFactor ?? 1.0)
        }
        needsDisplay = true
    }
    
    func updateCrosshairPosition(_ screenPosition: NSPoint) {
        // Convert screen coordinates to window coordinates
        let windowPosition = window?.convertPoint(fromScreen: screenPosition) ?? screenPosition
        // Convert window coordinates to view coordinates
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
            // Draw outer glow in high contrast mode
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