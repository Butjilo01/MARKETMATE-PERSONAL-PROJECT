//
//  ScannerView.swift
//  MarketMate
//
//  Created by admin on 22/1/2026.
//
import SwiftUI

struct ScannerView: View {
    @Environment(\.dismiss) var dismiss
    @State private var scannedCode = ""

    var body: some View {
        ZStack {
            // Conditional platform-specific scanner
            #if os(iOS)
            // Use real scanner on iOS (replace with your AVFoundation scanner)
            RealQRCodeScannerView { code in
                scannedCode = code
                dismiss()
                print("Scanned:", code)
            }
            #else
            // Use mock scanner on macOS
            MockQRCodeScannerView { code in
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

// MARK: - Mock scanner for macOS
struct MockQRCodeScannerView: View {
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

// MARK: - Placeholder for iOS scanner
#if os(iOS)
struct RealQRCodeScannerView: View {
    var completion: (String) -> Void
    
    var body: some View {
        // Replace this with your actual AVFoundation scanner
        Text("iOS QR Scanner goes here")
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.black.opacity(0.05))
    }
}
#endif

#Preview {
    ScannerView()
}
