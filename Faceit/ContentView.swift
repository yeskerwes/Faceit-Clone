//
//  ContentView.swift
//  Faceit
//
//  Created by Bakdaulet Yeskermes on 10.04.2026.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab: Tab = .games
    @State private var selectedSubTab: String = "Итоги"
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                VStack {
                    HeaderView()
                        .padding()
                    
                    ScrollView {
                        VStack(spacing: 16) {
                            ProfileView()
                            
                            TabsView(selectedTab: $selectedTab)
                            
                            contentView
                        }
                        .padding()
                    }
                }
            }
        }
    }
    
    @ViewBuilder
    var contentView: some View {
        switch selectedTab {
            
        case .games:
            VStack(spacing: 16) {
                SubTabsView(selectedTab: $selectedSubTab)
                
                switch selectedSubTab {
                case "Итоги":
                    RatingCardView()
                    RecentResultsView()
                    MatchesView()
                    
                case "История матчей":
                    MatchesView()
                    
                case "Статистика":
                    RecentResultsView()
                    
                case "Лиги":
                    LeagueView()
                    
                case "Турнир":
                    TourView()
                    
                default:
                    EmptyView()
                }
            }
            
        case .friends:
            FriendsView()
            
        case .video:
            VideoView()
            
        case .guestbook:
            GuestView()
            
        case .inventory:
            InvenView()
            
        case .clubs:
            ClubsView()
            
        case .teams:
            TeamView()
        }
    }
}

struct VideoView: View {
    var body: some View {
        Spacer()
        VStack(spacing: 12) {
            
            Text("Нет доступных хайлайтов")
                .font(Font.custom("Play-Bold", size: 20))
            Text("У этого игрока нет хайлайтов")
                .font(Font.custom("Play-Regular", size: 16))
        }
        .foregroundColor(.white)
    }
}

struct LeagueView: View {
    var body: some View {
        Spacer()
        VStack(spacing: 12) {
            
            Text("Не найдено ни одного результата")
                .font(Font.custom("Play-Bold", size: 20))
            Text("Игрок -bbaxa не играл ни в одной матче лиги.")
                .font(Font.custom("Play-Regular", size: 16))
        }
        .foregroundColor(.white)
    }
}

struct TourView: View {
    var body: some View {
        Spacer()
        VStack(spacing: 12) {
            
            Text("Не найдено ни одного результата")
                .font(Font.custom("Play-Bold", size: 20))
            Text("-bbaxa пока не присоединился(ась) к каким либо турнирам.")
                .font(Font.custom("Play-Regular", size: 16))
        }
        .foregroundColor(.white)
    }
}

struct GuestView: View {
    var body: some View {
        Spacer()
        VStack(spacing: 12) {
            
            Text("Гостевая книга пуста")
                .font(Font.custom("Play-Bold", size: 20))
            Text("Пока нет постов")
                .font(Font.custom("Play-Regular", size: 16))
        }
        .foregroundColor(.white)
    }
}

struct InvenView: View {
    var body: some View {
        Spacer()
        VStack(spacing: 12) {
            
            Text("Инвентарь пуста")
                .font(Font.custom("Play-Bold", size: 20))
            Text("Не найдено ни одного результата")
                .font(Font.custom("Play-Regular", size: 16))
        }
        .foregroundColor(.white)
    }
}

struct ClubsView: View {
    var body: some View {
        Spacer()
        VStack(spacing: 12) {
//            Image(systemName: "app.connected.to.app.below.fill")
//                .resizable()
//                .frame(width: 80, height: 64)
            Spacer()
            Text("Нет доступных клубов")
                .font(Font.custom("Play-Bold", size: 20))
            Text("Этот игрок не присоединился ни к одному клубу")
                .font(Font.custom("Play-Regular", size: 16))
        }
        .foregroundColor(.white)
    }
}

struct TeamView: View {
    var body: some View {
        Spacer()
        VStack(spacing: 12) {
            
//            Image(systemName: "person.2.fill")
//                .resizable()
//                .frame(width: 96, height: 64)
            Spacer()
            Text("Нет доступных команд")
                .font(Font.custom("Play-Bold", size: 20))
            Text("Этот игрок не присоединился ни к одной команде")
                .font(Font.custom("Play-Regular", size: 16))
        }
        .foregroundColor(.white)
    }
}

struct HeaderView: View {
    var body: some View {
        HStack {
            
            Text("Profile")
                .font(.custom("Play-Bold", size: 24))
                .foregroundColor(.white)
            
            Spacer()
            
            NavigationLink {
                EditProfileView()
            } label: {
                Image(systemName: "gearshape")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.gray)
            }
            .buttonStyle(.plain)
        }
    }
}

enum Tab: String, CaseIterable {
    case games = "ИГРЫ"
    case friends = "ДРУЗЬЯ"
    case video = "ВИДЕО"
    case guestbook = "ГОСТЕВАЯ КНИГА"
    case inventory = "ИНВЕНТАРЬ"
    case clubs = "КЛУБЫ"
    case teams = "КОМАНДЫ"
}

struct TabsView: View {
    @Binding var selectedTab: Tab
    
    let tabs = Tab.allCases
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 24) {
                ForEach(tabs, id: \.self) { tab in
                    VStack {
                        Text(tab.rawValue)
                            .foregroundColor(tab == selectedTab ? .fOrange : .gray)
                            .font(.custom("Play-Bold", size: 16))
                        
                        Rectangle()
                            .fill(tab == selectedTab ? Color.fOrange : Color.clear)
                            .frame(height: 2)
                    }
                    .onTapGesture {
                        withAnimation {
                            selectedTab = tab
                        }
                    }
                }
            }
        }
    }
}
struct SubTabsView: View {
    @Binding var selectedTab: String
    
    let tabs = ["Итоги", "История матчей", "Статистика", "Лиги", "Турнир"]
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(tabs, id: \.self) { tab in
                    Text(tab)
                        .font(.custom("Play-Bold", size: 14))
                        .foregroundColor(selectedTab == tab ? .white : .gray)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(
                            selectedTab == tab
                            ? Color.fOrange
                            : Color.black
                        )
                        .cornerRadius(8)
                        .onTapGesture {
                            selectedTab = tab
                        }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
