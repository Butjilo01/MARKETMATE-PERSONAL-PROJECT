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
                //MARK: FINANCIAL GROWTH SECTION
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
                            //MARK: Revenue Bar (Lighter)
                            BarMark(
                                x: .value("Month", item.month),
                                y: .value("Revenue", item.revenue)
                            )
                            .foregroundStyle(.green.opacity(0.2))
                            
                            //MARK: Profit Bar (Solid)
                            BarMark(
                                x: .value("Month", item.month),
                                y: .value("Profit", item.profit)
                            )
                            .foregroundStyle(.green)
                        }
                        .frame(height: 200)
                    }
                    .padding(.vertical, 10)
                }
                
                //MARK: TOP PRODUCTS SECTION
                Section("Top Selling Products") {
                    ProductRankingRow(rank: 1, name: "Organic Coffee", sales: 154, trend: "+12%")
                    ProductRankingRow(rank: 2, name: "Artisan Bread", sales: 98, trend: "+5%")
                }
                
                //MARK: EXPORT SECTION
                Section {
                    let reportURL = generatePDF()
                    ShareLink(item: reportURL) {
                        Label("Export Tax Report (PDF)", systemImage: "doc.badge.arrow.up")
                            .fontWeight(.semibold)
                            .foregroundColor(.blue)
                    }
                } footer: {
                    Text("PDF reports include monthly revenue and profit breakdowns.")
                }
            }
            .navigationTitle("Analytics")
        }
        .preferredColorScheme(isDarkMode ? .dark : .light)
    }
    
    // MARK: - PDF Generation Logic
    
    @MainActor
    func generatePDF() -> URL {
        let pdfView = VStack(alignment: .leading, spacing: 15) {
            Text("MarketMate Sales Report")
                .font(.largeTitle).bold()
            
            Text("Business: MarketMate Central")
                .font(.headline)
            
            Text("Generated on: \(Date().formatted(date: .abbreviated, time: .shortened))")
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            Divider().padding(.vertical)
            
            HStack {
                Text("Month").bold()
                Spacer()
                Text("Revenue").bold()
                Spacer()
                Text("Profit").bold()
            }
            .padding(.horizontal)
            
            ForEach(performanceData) { item in
                HStack {
                    Text(item.month)
                    Spacer()
                    Text("$\(Int(item.revenue))")
                    Spacer()
                    Text("$\(Int(item.profit))")
                        .foregroundColor(.green)
                }
                .padding(.horizontal)
                Divider()
            }
            
            Spacer()
            
            Text("Confidential - For Internal Use Only")
                .font(.caption)
                .foregroundColor(.secondary)
        }
            .padding(50)
            .frame(width: 612, height: 792)
            .background(Color.white)
        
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

#Preview {
    AnalyticsView()
}
