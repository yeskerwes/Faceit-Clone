//
//  ProfileView.swift
//  Faceit
//
//  Created by Bakdaulet Yeskermes on 16.04.2026.
//

import SwiftUI

struct ProfileView: View {
    var body: some View {
        VStack(spacing: 30){
            VStack(){
                ZStack(alignment: .center){
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.fGray.opacity(1))
                        .frame(width: 340, height: 440)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.bGray, lineWidth: 1)
                        )
                    VStack(spacing: 16){
                        Image("avatar")
                            .resizable()
                            .frame(width: 150, height: 150)
                            .clipShape(Circle())
                            .overlay(
                                Circle()
                                    .stroke(Color.bGray, lineWidth: 2)
                            )
                        HStack{
                            Text("-bbaxa")
                                .font(.custom("Play-Bold", size: 24))
                                .foregroundColor(.white)
                            Image(systemName: "checkmark.seal.fill")
                                .foregroundColor(.white)
                        }
                    }
                }
            }
            
            VStack(alignment: .leading, spacing: 8) {
                
                Text("Участник с 14 марта 2023 г.")
                    .font(.custom("Play-Bold", size: 16))
                Text("Ничего не известно")
                    .foregroundColor(.gray)
                
                HStack {
                    Image("kzflag")
                        .resizable()
                        .frame(width: 20, height: 16)
                    Text("Казахстан")
                }
            }
            .frame(width: 380, alignment: .init(horizontal: .leading, vertical: .top))
            .font(.custom("Play-Regular", size: 16))
            .foregroundColor(.white)
        }
    }
}

struct RatingCardView: View {
    var body: some View {
        VStack(spacing: 16) {
            VStack{
                Image("lvl")
                    .resizable()
                    .frame(width: 65, height: 65)
                
                Text("2043")
                    .font(.custom("Play-Bold", size: 24))
                    .foregroundColor(.white)
            }
            
            Divider().background(Color.gray)
            
            VStack(spacing: 8){
                HStack(spacing: 20) {
                    Text("270 матчей")
                    Text("50.0% победы")
                }
                
                HStack(spacing: 24) {
                    HStack(spacing: 8) {
                        Image("kzflag")
                            .resizable()
                            .frame(width: 20, height: 16)
                        Text("12 566")
                    }
                    HStack(spacing: 8) {
                        Image("euflag")
                            .resizable()
                            .frame(width: 20, height: 16)
                        Text("309 709")
                    }
                }
            }
            .font(.custom("Play-Bold", size: 14))
            .foregroundColor(.white)
        }
        .padding()
        .overlay(alignment: .top) {
            Rectangle()
                .frame(height: 2)
                .foregroundColor(.red.opacity(1))
        }
        .background(
            RadialGradient(
                colors: [Color.red.opacity(0.2), Color.fGray],
                center: .top,
                startRadius: 20,
                endRadius: 300
            )
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.bGray, lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

struct StatItem: View {
    let icon: String
    let value: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
            Text(value)
        }
    }
}

struct Match: Identifiable {
    let id = UUID()
    let date: String
    let isWin: Bool
    let score: String
    let map: String
    let mode: String
    let elo: Int
    let eloChange: Int
}

struct MatchesView: View {
    
    let matches: [Match] = [
        Match(date: "Пн 6 апр.", isWin: true, score: "13 : 5", map: "Mirage", mode: "5v5", elo: 2043, eloChange: 25),
        Match(date: "Пн 6 апр.", isWin: false, score: "8 : 13", map: "Anubis", mode: "5v5", elo: 2018, eloChange: -25),
        Match(date: "Пн 6 апр.", isWin: true, score: "13 : 7", map: "Mirage", mode: "5v5", elo: 2043, eloChange: 27),
        Match(date: "Пн 6 апр.", isWin: true, score: "13 : 10", map: "Ancient", mode: "5v5", elo: 2016, eloChange: 28),
        Match(date: "Вс 29 марта", isWin: true, score: "13 : 11", map: "Mirage", mode: "5v5", elo: 1988, eloChange: 21)
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Последние матчи")
                    .foregroundColor(.white)
                    .font(.custom("Play-Regular", size: 18))
                    .bold()
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.white)
            }
            ForEach(matches) { match in
                MatchRow(match: match)
            }
        }
    }
}

struct MatchRow: View {
    let match: Match
    
    var body: some View {
        HStack(spacing: 12) {
            Rectangle()
                .fill(match.isWin ? Color.green : Color.red)
                .frame(width: 4)
                .cornerRadius(2)
            
            VStack(alignment: .leading, spacing: 8) {
                
                Text(match.date)
                    .foregroundColor(.white)
                
                HStack {
                    Text(match.isWin ? "W" : "П")
                        .bold()
                        .frame(width: 20, height: 20)
                        .background(match.isWin ? Color.green : Color.red)
                        .cornerRadius(6)
                    
                    Text(match.score)
                        .foregroundColor(.white)
                }
                
                HStack(spacing: 8) {
                    Image("lvl")
                        .resizable()
                        .frame(width: 20, height: 20)
                    
                    Text("\(match.elo)")
                        .foregroundColor(.white)
                        .font(.custom("Play-Regular", size: 14))
                    
                    HStack(spacing: 4) {
                        Image(systemName: match.eloChange > 0 ? "arrow.up" : "arrow.down")
                        Text("\(abs(match.eloChange))")
                    }
                    .foregroundColor(match.eloChange > 0 ? .green : .red)
                }
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 6) {
                Text(match.map)
                    .foregroundColor(.white)
                
                Text(match.mode)
                    .foregroundColor(.gray)
                
                Text("Matchmaking")
                    .foregroundColor(.gray)
            }
        }
        .font(.custom("Play-Regular", size: 14))
        .padding()
        .background(Color.fGray)
        .cornerRadius(12)
    }
}
