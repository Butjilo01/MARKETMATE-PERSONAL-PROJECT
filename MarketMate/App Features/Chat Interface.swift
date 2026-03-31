//
//  Chat Interface.swift
//  MarketMate
//
//  Created by admin on 19/1/2026.
//

import SwiftUI

// MARK: - Main Chat View
struct DirectMessageView: View {
    let thread: ChatThread
    @StateObject private var vm = ChatViewModel()
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Image(systemName: thread.productImage)
                    .padding(8)
                    .background(Color.green.opacity(0.1))
                    .clipShape(Circle())
                
                VStack(alignment: .leading) {
                    Text(thread.productName).font(.subheadline.bold())
                    Text("Customer inquiry").font(.caption).foregroundColor(.secondary)
                }
                Spacer()
                Image(systemName: "chevron.right").font(.caption).foregroundColor(.secondary)
            }
            .padding()
            .background(.ultraThinMaterial)
            
            // Message List
            ScrollViewReader { proxy in
                ScrollView {
                    VStack(spacing: 16) {
                        ForEach(vm.chatMessages) { msg in
                            ChatBubbleView(message: msg)
                                .id(msg.id)
                        }
                    }
                    .padding()
                }
                .onChange(of: vm.chatMessages) { _ in
                    
                    withAnimation {
                        proxy.scrollTo(vm.chatMessages.last?.id, anchor: .bottom)
                    }
                }
            }
            
            
            VStack(spacing: 0) {
                Divider()
                HStack(spacing: 12) {
                    Button(action: {}) {
                        Image(systemName: "camera.fill")
                            .font(.title3)
                            .foregroundColor(.gray)
                    }
                    
                    TextField("Type a message...", text: $vm.newMessage, axis: .vertical)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(Color(.systemGray6))
                        .cornerRadius(20)
                        .lineLimit(1...5)
                    
                    Button(action: vm.sendMessage) {
                        Image(systemName: "arrow.up.circle.fill")
                            .font(.system(size: 32))
                            .foregroundColor(vm.newMessage.isEmpty ? .gray : .green)
                    }
                    .disabled(vm.newMessage.isEmpty)
                }
                .padding(.horizontal)
                .padding(.vertical, 10)
            }
            .background(.ultraThinMaterial)
        }
        .navigationTitle(thread.customerName)
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            vm.loadMessages(for: thread)
        }
    }
}

// MARK: - Chat Bubble
struct ChatBubbleView: View {
    let message: Message
    
    var body: some View {
        HStack {
            if !message.isFromCustomer { Spacer() }
            
            VStack(alignment: message.isFromCustomer ? .leading : .trailing, spacing: 4) {
                Text(message.text)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(message.isFromCustomer ? Color(.systemGray5) : Color.green)
                    .foregroundColor(message.isFromCustomer ? .primary : .white)
                    .clipShape(ChatBubbleShape(isFromCustomer: message.isFromCustomer))
                
                Text(message.timestamp, style: .time)
                    .font(.system(size: 10))
                    .foregroundColor(.secondary)
                    .padding(.horizontal, 4)
            }
            
            if message.isFromCustomer { Spacer() }
        }
    }
}

struct ChatBubbleShape: Shape {
    let isFromCustomer: Bool
    
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect,
                                byRoundingCorners: [
                                    .topLeft,
                                    .topRight,
                                    isFromCustomer ? .bottomRight : .bottomLeft
                                ],
                                cornerRadii: CGSize(width: 16, height: 16))
        return Path(path.cgPath)
    }
}

// MARK: - Preview
#Preview {
    NavigationStack {
        DirectMessageView(thread: ChatThread(
            customerName: "Preview User",
            lastMessage: "Is this still available?",
            productName: "Sample Item",
            productImage: "cart.fill",
            unreadCount: 0,
            messages: [
                Message(text: "Hello! Is this still available?", isFromCustomer: true, timestamp: Date()),
                Message(text: "Yes, it is!", isFromCustomer: false, timestamp: Date())
            ]
        ))
    }
}
