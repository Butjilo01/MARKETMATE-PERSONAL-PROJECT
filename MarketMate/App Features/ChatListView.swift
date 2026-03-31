//
//  ChatListView.swift
//  MarketMate
//
//  Created by admin on 3/27/26.
//

import SwiftUI

struct ChatListView: View {
    @StateObject private var vm = ChatViewModel()
    
    
    let sampleThreads = [
        ChatThread(customerName: "John Doe", lastMessage: "Is the Mac available?", productName: "MacBook Pro", productImage: "laptopcomputer", unreadCount: 2, messages: []),
        ChatThread(customerName: "Sarah Smith", lastMessage: "Thanks for the help!", productName: "iPhone 15", productImage: "iphone", unreadCount: 0, messages: [])
    ]
    
    var body: some View {
        List(sampleThreads) { thread in
            NavigationLink(destination: DirectMessageView(thread: thread)) {
                HStack(spacing: 12) {
                    Image(systemName: thread.productImage)
                        .padding(10)
                        .background(Color.green.opacity(0.1))
                        .clipShape(Circle())
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(thread.customerName).font(.headline)
                        Text(thread.lastMessage)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .lineLimit(1)
                    }
                    
                    Spacer()
                    
                    if thread.unreadCount > 0 {
                        Text("\(thread.unreadCount)")
                            .font(.caption2.bold())
                            .foregroundColor(.white)
                            .padding(6)
                            .background(Color.green)
                            .clipShape(Circle())
                    }
                }
                .padding(.vertical, 4)
            }
        }
        .navigationTitle("Messages")
    }
}
