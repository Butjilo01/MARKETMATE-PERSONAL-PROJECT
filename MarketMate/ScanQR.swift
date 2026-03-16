//
//  ScanQR.swift
//  MarketMate
//
//  Created by admin on 22/1/2026.
//
import SwiftUI

struct PlatformScannerView: View {
    @Environment(\.dismiss) var dismiss
    @State private var scannedCode = ""

    var body: some View {
        ZStack {
            #if os(iOS)
            // Use real QR scanner only on iOS
            QRCodeScannerView { code in
                scannedCode = code
                dismiss()
                print("Scanned:", code)
            }
            #else
            // Use mock scanner on macOS
            MockScannerView { code in
                scannedCode = code
                dismiss()
                print("Scanned:", code)
            }
            #endif

            VStack {
                Spacer()
                Text("Align QR code within frame")
                    .padding()
                    .background(Color.black.opacity(0.6))
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .padding(.bottom, 40)
            }
        }
        .ignoresSafeArea()
    }
}

// MARK: - Mock Scanner for macOS
struct MockScannerView: View {
    var completion: (String) -> Void

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "qrcode.viewfinder")
                .font(.system(size: 80))
                .foregroundColor(.green)

            Text("QR Scanner Simulation")
                .font(.title2.bold())

            Text("Camera scanning is not available on macOS.\nClick below to simulate a scan.")
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
                .padding(.horizontal)

            Button("Simulate Scan") {
                completion("MM-QR-123456")
            }
            .buttonStyle(.borderedProminent)
            .tint(.green)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black.opacity(0.05))
    }
}

// MARK: - Real iOS Scanner
#if os(iOS)
import UIKit
import AVFoundation

struct QRCodeScannerView: UIViewControllerRepresentable {
    var completion: (String) -> Void

    func makeUIViewController(context: Context) -> UIViewController {
        let controller = UIViewController()
        let session = AVCaptureSession()

        guard let device = AVCaptureDevice.default(for: .video),
              let input = try? AVCaptureDeviceInput(device: device) else {
            return controller
        }

        let output = AVCaptureMetadataOutput()
        if session.canAddInput(input) && session.canAddOutput(output) {
            session.addInput(input)
            session.addOutput(output)

            output.setMetadataObjectsDelegate(context.coordinator, queue: .main)
            output.metadataObjectTypes = [.qr, .ean8, .ean13, .code128]
        }

        let previewLayer = AVCaptureVideoPreviewLayer(session: session)
        previewLayer.videoGravity = .resizeAspectFill
        previewLayer.frame = UIScreen.main.bounds

        controller.view.layer.addSublayer(previewLayer)
        session.startRunning()

        return controller
    }

    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(completion: completion)
    }

    class Coordinator: NSObject, AVCaptureMetadataOutputObjectsDelegate {
        var completion: (String) -> Void

        init(completion: @escaping (String) -> Void) {
            self.completion = completion
        }

        func metadataOutput(
            _ output: AVCaptureMetadataOutput,
            didOutput metadataObjects: [AVMetadataObject],
            from connection: AVCaptureConnection
        ) {
            guard let object = metadataObjects.first as? AVMetadataMachineReadableCodeObject,
                  let value = object.stringValue else { return }

            completion(value)
        }
    }
}
#endif

#Preview {
    PlatformScannerView()
}
