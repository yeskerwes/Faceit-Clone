//
//  RecentResultsView.swift
//  Faceit
//
//  Created by Bakdaulet Yeskermes on 12.04.2026.
//

import SwiftUI

struct RecentResultsView: View {
    
    let data: [CGFloat] = [1800, 1900, 1850, 1950, 1950, 1980, 1950, 1920, 1900, 1980, 1930, 2000, 2100]
    
    let results: [Bool] = [true, true, false, true, false, true, true, false, true, true, true, false, true, true, true, false, true, false, true, true, false, true, true, true, false, true, true, true, false, true]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {

            HStack {
                Text("Недавние результаты")
                    .foregroundColor(.white)
                    .font(.custom("Play-Regular", size: 18))
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
            }
            
            LineChart(data: data)
                .frame(height: 180)

            ResultDotsView(results: results)
            
            EloStatsView()
            
            StatsGridView()

        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.fGray)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.bGray)
                )
        )
    }
}

struct LineChart: View {
    let data: [CGFloat]

    var body: some View {
        GeometryReader { geo in
            ZStack {

                Path { path in
                    guard let first = data.first else { return }

                    let height = geo.size.height
                    let width = geo.size.width
                    let maxValue = data.max() ?? 1
                    let minValue = data.min() ?? 0
                    let stepX = width / CGFloat(data.count - 1)

                    func y(_ value: CGFloat) -> CGFloat {
                        height - ((value - minValue) / (maxValue - minValue)) * height
                    }

                    path.move(to: CGPoint(x: 0, y: y(first)))

                    for i in data.indices {
                        path.addLine(to: CGPoint(
                            x: CGFloat(i) * stepX,
                            y: y(data[i])
                        ))
                    }

                    path.addLine(to: CGPoint(x: width, y: height))
                    path.addLine(to: CGPoint(x: 0, y: height))
                    path.closeSubpath()
                }
                .fill(
                    LinearGradient(
                        colors: [Color.fOrange.opacity(0.4), Color.clear],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )

                Path { path in
                    guard let first = data.first else { return }

                    let height = geo.size.height
                    let width = geo.size.width
                    let maxValue = data.max() ?? 1
                    let minValue = data.min() ?? 0
                    let stepX = width / CGFloat(data.count - 1)

                    func y(_ value: CGFloat) -> CGFloat {
                        height - ((value - minValue) / (maxValue - minValue)) * height
                    }

                    path.move(to: CGPoint(x: 0, y: y(first)))

                    for i in data.indices {
                        path.addLine(to: CGPoint(
                            x: CGFloat(i) * stepX,
                            y: y(data[i])
                        ))
                    }
                }
                .stroke(Color.fOrange, lineWidth: 3)

                if let last = data.last {
                    let height = geo.size.height
                    let width = geo.size.width
                    let maxValue = data.max() ?? 1
                    let minValue = data.min() ?? 0

                    let stepX = width / CGFloat(data.count - 1)

                    let x = CGFloat(data.count - 1) * stepX
                    let y = height - ((last - minValue) / (maxValue - minValue)) * height

                    Circle()
                        .fill(Color.fOrange)
                        .frame(width: 10, height: 10)
                        .position(x: x, y: y)
                }
            }
        }
    }
}

struct ResultDotsView: View {
    let results: [Bool]

    var body: some View {
        HStack(spacing: 6) {
            ForEach(results.indices, id: \.self) { i in
                Circle()
                    .fill(results[i] ? Color.green : Color.red)
                    .frame(width: 6, height: 6)
            }
        }
    }
}

struct EloStatsView: View {
    
    let currentElo: Int = 2043
    let minElo: Int = 1850
    let maxElo: Int = 2043
    let change: Int = +193
    let winStreak: Int = 6
    
    var progress: CGFloat {
        FaceitLogic.calculateEloProgress(
            current: currentElo,
            minElo: minElo,
            maxElo: maxElo
        )
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            
            HStack(spacing: 6) {
                Text("W 17")
                    .foregroundColor(.green)
                Text("/")
                    .foregroundColor(.gray)
                
                Text("П 13")
                    .foregroundColor(.red)
            }
            .font(.custom("Play-Bold", size: 16))
            
            VStack(spacing: 8){
                Image("lvl")
                    .resizable()
                    .frame(width: 40, height: 40)

                HStack(){
                    Text("Изменение Elo:")
                        .foregroundColor(.gray)
                        .font(.custom("Play-Regular", size: 16))
                    Spacer()
                    Text(FaceitLogic.eloChangeText(change))
                        .foregroundColor(.white)
                        .font(.custom("Play-Bold", size: 16))
                }
                
                Divider().background(Color.bGray)
                
                HStack() {
                    Text("Серия побед")
                        .foregroundColor(.gray)
                        .font(.custom("Play-Regular", size: 16))
                    Spacer()
                    Text("🔥 \(winStreak)")
                        .foregroundColor(.fOrange)
                        .font(.custom("Play-Bold", size: 16))
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.fGray.opacity(0.2))
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.bGray)
                )
        )
    }
}

struct StatCardView: View {
    let title: String
    let value: String
    
    var body: some View {
        VStack(spacing: 8) {
            Text(value)
                .foregroundColor(.white)
                .font(.custom("Play-Bold", size: 20))
            
            Text(title)
                .foregroundColor(.gray)
                .font(.custom("Play-Regular", size: 16))
        }
        .frame(maxWidth: .infinity, minHeight: 80)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.fGray)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.bGray)
                )
        )
    }
}

struct StatsGridView: View {
    var body: some View {
        VStack(spacing: 12) {
            
            HStack(spacing: 12) {
                StatCardView(title: "Победы, %", value: "60%")
                StatCardView(title: "K/D/A", value: "18 / 15 / 4")
            }
            
            HStack(spacing: 12) {
                StatCardView(title: "K/D", value: "1.20")
                StatCardView(title: "K/R", value: "0.84")
            }
            
            HStack(spacing: 12) {
                StatCardView(title: "HS%", value: "67%")
                StatCardView(title: "ADR", value: "80.5")
            }
        }
    }
}

#Preview {
    RecentResultsView()
}
