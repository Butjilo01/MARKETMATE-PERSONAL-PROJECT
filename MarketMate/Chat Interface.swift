//
//  Chat Interface.swift
//  MarketMate
//
//  Created by admin on 19/1/2026.
//
import SwiftUI


// MARK: - Inbox View
struct ChatView: View {
    @AppStorage("isDarkMode") private var isDarkMode = false
    @State private var threads = [
        ChatThread(
            customerName: "Alice Smith",
            lastMessage: "Is the Organic Coffee still available?",
            productName: "Organic Coffee",
            productImage: "cup.and.saucer.fill",
            unreadCount: 2,
            messages: [
                Message(text: "Hi! Is the Organic Coffee still available for delivery today?", isFromCustomer: true, timestamp: Date())
            ]
        ),
        ChatThread(
            customerName: "Bob Burger",
            lastMessage: "Do you have more bread?",
            productName: "Artisan Bread",
            productImage: "bagel.fill",
            unreadCount: 0,
            messages: [
                Message(text: "Hello! Do you have more bread in stock?", isFromCustomer: true, timestamp: Date())
            ]
        )
    ]
    
    var body: some View {
        NavigationStack {
            List(threads) { thread in
                NavigationLink(destination: DirectMessageView(thread: thread)) {
                    HStack(spacing: 15) {
                        ZStack {
                            Circle().fill(.green.opacity(0.2))
                            Text(String(thread.customerName.first ?? "U"))
                                .bold()
                                .foregroundColor(.green)
                        }
                        .frame(width: 50, height: 50)
                        
                        VStack(alignment: .leading, spacing: 5) {
                            HStack {
                                Text(thread.customerName)
                                    .font(.headline)
                                Spacer()
                                if thread.unreadCount > 0 {
                                    Circle()
                                        .fill(.blue)
                                        .frame(width: 10, height: 10)
                                }
                            }
                            
                            Text(thread.lastMessage)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                                .lineLimit(1)
                        }
                        Image(systemName: thread.productImage)
                            .font(.caption)
                            .padding(8)
                            .background(Color(.systemGray6))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                    .padding(.vertical, 4)
                }
            }
            .navigationTitle("Messages")
            .listStyle(.plain)
        }
        .preferredColorScheme(isDarkMode ? .dark : .light)
    }
}

// MARK: - Dynamic Direct Message View
struct DirectMessageView: View {
    let thread: ChatThread
    @State private var newMessage = ""
    @State private var chatMessages: [Message] = []

    var body: some View {
        VStack(spacing: 0) {

            // --- Product Info Header ---
            HStack {
                Image(systemName: thread.productImage)
                    .foregroundColor(.green)
                    .font(.headline)
                
                Text("Inquiry about: ") + Text(thread.productName).bold()
                
                Spacer()
                
                Text("In Stock")
                    .font(.caption2.bold())
                    .padding(5)
                    .background(Color.green.opacity(0.2))
                    .foregroundColor(.green)
                    .cornerRadius(5)
            }
            .padding()
            .background(Color.green.opacity(0.1))

            // --- Chat Messages ScrollView ---
            ScrollViewReader { scrollView in
                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(chatMessages) { msg in
                            ChatBubbleView(message: msg)
                                .id(msg.id)
                        }
                    }
                    .padding()
                }
                .onChange(of: chatMessages.count) { _ in
                    // Scroll to the latest message
                    if let lastID = chatMessages.last?.id {
                        withAnimation {
                            scrollView.scrollTo(lastID, anchor: .bottom)
                        }
                    }
                }
            }

            // --- Message Input ---
            HStack(spacing: 12) {
                Button(action: {}) {
                    Image(systemName: "plus")
                        .foregroundColor(.green)
                }

                TextField("Message...", text: $newMessage)
                    .padding(10)
                    .background(Color(.systemGray6))
                    .cornerRadius(20)

                Button(action: sendMessage) {
                    Image(systemName: "paperplane.fill")
                        .foregroundColor(newMessage.isEmpty ? .gray : .green)
                }
                .disabled(newMessage.isEmpty)
            }
            .padding()
            .background(.ultraThinMaterial)
        }
        .navigationTitle(thread.customerName)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.hidden, for: .tabBar) // ✅ Hide tab bar on this screen
        .onAppear {
            self.chatMessages = thread.messages
        }
    }

    // MARK: - Send Message
    private func sendMessage() {
        let msg = Message(
            text: newMessage,
            isFromCustomer: false,
            timestamp: Date()
        )
        chatMessages.append(msg)
        newMessage = ""
    }
}

// MARK: - Chat Bubble Component
struct ChatBubbleView: View {
    let message: Message

    var body: some View {
        HStack {
            if !message.isFromCustomer { Spacer() }

            Text(message.text)
                .padding(12)
                .background(message.isFromCustomer ? Color(.systemGray5) : Color.green)
                .foregroundColor(message.isFromCustomer ? .primary : .white)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                .frame(maxWidth: 280, alignment: message.isFromCustomer ? .leading : .trailing)

            if message.isFromCustomer { Spacer() }
        }
    }
}

// MARK: - Preview
#Preview {
    DirectMessageView(thread: ChatThread(
        customerName: "Alice Smith",
        lastMessage: "Is the Organic Coffee still available?",
        productName: "Organic Coffee",
        productImage: "cup.and.saucer.fill",
        unreadCount: 2,
        messages: [
            Message(text: "Hi! Is the Organic Coffee still available for delivery today?", isFromCustomer: true, timestamp: Date())
        ]
    ))
}
