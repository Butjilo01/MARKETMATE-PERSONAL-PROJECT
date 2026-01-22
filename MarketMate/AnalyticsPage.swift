//
//  AnalyticsPage.swift
//  MarketMate
//
//  Created by admin on 20/1/2026.
//
import SwiftUI
import Charts

struct AnalyticsView: View {
    @AppStorage("isDarkMode") private var isDarkMode = false
    
    let performanceData = [
        ProfitMetric(month: "Oct", revenue: 8500, profit: 3200),
        ProfitMetric(month: "Nov", revenue: 9200, profit: 4100),
        ProfitMetric(month: "Dec", revenue: 14500, profit: 6800),
        ProfitMetric(month: "Jan", revenue: 11000, profit: 5200)
    ]

    var body: some View {
        NavigationStack {
            List {
                Section("Financial Growth") {
                    VStack(alignment: .leading, spacing: 15) {
                        HStack {
                            VStack(alignment: .leading) {
                                Text("Total Profit").font(.caption).foregroundColor(.secondary)
                                Text("$5,200.00").font(.title2.bold()).foregroundColor(.green)
                            }
                            Spacer()
                            VStack(alignment: .trailing) {
                                Text("Margin").font(.caption).foregroundColor(.secondary)
                                Text("47.2%").font(.title2.bold()).foregroundColor(.blue)
                            }
                        }
                        
                        Chart(performanceData) { item in
                            BarMark(x: .value("Month", item.month), y: .value("Revenue", item.revenue))
                                .foregroundStyle(.green.opacity(0.2))
                            BarMark(x: .value("Month", item.month), y: .value("Profit", item.profit))
                                .foregroundStyle(.green)
                        }
                        .frame(height: 200)
                    }
                    .padding(.vertical, 10)
                }

                Section("Top Selling Products") {
                    ProductRankingRow(rank: 1, name: "Organic Coffee", sales: 154, trend: "+12%")
                    ProductRankingRow(rank: 2, name: "Artisan Bread", sales: 98, trend: "+5%")
                }
                
                // --- THE EXPORT SECTION ---
                Section {
                    ShareLink(item: generatePDF()) {
                        Label("Export Tax Report (PDF)", systemImage: "doc.badge.arrow.up")
                            .fontWeight(.semibold)
                            .foregroundColor(.blue)
                    }
                }
            }
            .navigationTitle("Analytics")
        }
        .preferredColorScheme(isDarkMode ? .dark : .light)
    }

    // --- LOGIC FUNCTIONS (Must be INSIDE the struct, AFTER the body) ---
    
    @MainActor
    func generatePDF() -> URL {
        let pdfView = VStack(alignment: .leading, spacing: 10) {
            Text("MarketMate Sales Report").font(.title).bold()
            Text("Business: MarketMate Central").font(.headline)
            Text("Report Date: \(Date().formatted())").font(.caption)
            Divider()
            ForEach(performanceData) { item in
                HStack {
                    Text(item.month).bold()
                    Spacer()
                    Text("Rev: $\(Int(item.revenue))")
                    Text("Prof: $\(Int(item.profit))").foregroundColor(.green)
                }
            }
        }
        .padding(40)
        .frame(width: 600)

        let renderer = ImageRenderer(content: pdfView)
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("MarketMate_Report.pdf")

        renderer.render { size, context in
            var box = CGRect(origin: .zero, size: size)
            guard let pdfContext = CGContext(url as CFURL, mediaBox: &box, nil) else { return }
            pdfContext.beginPDFPage(nil)
            context(pdfContext)
            pdfContext.endPDFPage()
            pdfContext.closePDF()
        }
        return url
    }
}

// 3. Ranking Subview
struct ProductRankingRow: View {
    let rank: Int
    let name: String
    let sales: Int
    let trend: String
    
    var body: some View {
        HStack {
            Text("\(rank)").font(.headline).foregroundColor(.secondary).frame(width: 25)
            VStack(alignment: .leading) {
                Text(name).bold()
                Text("\(sales) units sold").font(.caption).foregroundColor(.secondary)
            }
            Spacer()
            Text(trend).font(.caption.bold()).foregroundColor(trend.contains("+") ? .green : .red)
        }
    }
}

#Preview {
    AnalyticsView()
}
