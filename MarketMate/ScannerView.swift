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
            QRCodeScannerView { code in
                scannedCode = code
                dismiss()
                print("Scanned:", code)
            }

            VStack {
                Spacer()
                Text("Align QR code within frame")
                    .padding()
                    .background(.black.opacity(0.6))
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .padding(.bottom, 40)
            }
        }
        .ignoresSafeArea()
    }
}

