import SwiftUI
import AVFoundation

// MARK: - CameraPreviewView

struct CameraPreviewView: UIViewRepresentable {
    
    // MARK: - Properties
    
    let session: AVCaptureSession
    
    // MARK: - UIViewRepresentable Protocol
    
    func makeUIView(context: Context) -> PreviewView {
        let view = PreviewView()
        view.session = session
        return view
    }
    
    func updateUIView(_ uiView: PreviewView, context: Context) {
        uiView.session = session
    }
    
    // MARK: - PreviewView (Custom UIView)
    
    class PreviewView: UIView {
        
        var session: AVCaptureSession? {
            didSet {
                previewLayer.session = session
            }
        }
        
        override class var layerClass: AnyClass {
            return AVCaptureVideoPreviewLayer.self
        }
        
        var previewLayer: AVCaptureVideoPreviewLayer {
            return layer as! AVCaptureVideoPreviewLayer
        }
        
        override init(frame: CGRect) {
            super.init(frame: frame)
            setupPreviewLayer()
        }
        
        required init?(coder: NSCoder) {
            super.init(coder: coder)
            setupPreviewLayer()
        }
        
        private func setupPreviewLayer() {
            previewLayer.videoGravity = .resizeAspectFill
        }
    }
}
