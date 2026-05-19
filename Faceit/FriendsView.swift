//
//  FriendsView.swift
//  Faceit
//
//  Created by Bakdaulet Yeskermes on 13.04.2026.
//

import SwiftUI

struct Friend: Identifiable {
    let id = UUID()
    let name: String
    let avatar: String
    let flag: String
    let level: Int
}

struct FriendsView: View {

    let friends: [Friend] = [
        Friend(name: "Axeliop", avatar: "person1", flag: "ruflag", level: 1),
        Friend(name: "_eremacyrex_", avatar: "person2", flag: "kzflag", level: 2),
        Friend(name: "azon_off", avatar: "person3", flag: "kzflag", level: 5),
        Friend(name: "myouiq", avatar: "person4", flag: "ruflag", level: 8),
        Friend(name: "professor63", avatar: "person5", flag: "kzflag", level: 8),
        Friend(name: "samikooo", avatar: "person6", flag: "ruflag", level: 10),
        Friend(name: "to1esh", avatar: "person7", flag: "kzflag", level: 5)
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 8) {
                ForEach(friends) { friend in
                    FriendRow(friend: friend)
                }
            }
        }
    }
}

struct FriendRow: View {

    let friend: Friend

    var body: some View {
        HStack(spacing: 20) {

            Image(friend.avatar)
                .resizable()
                .scaledToFill()
                .frame(width: 50, height: 50)
                .clipShape(Circle())

            HStack(spacing: 8) {
                Text(friend.name)
                    .foregroundColor(.white)
                    .font(.custom("Play-Bold", size: 18))

                Image(systemName: "checkmark.seal.fill")
                    .foregroundColor(.white)

                Image(friend.flag)
                    .resizable()
                    .frame(width: 22, height: 20)
                    .clipShape(RoundedRectangle(cornerRadius: 3))
            }

            Spacer()

            Image(FaceitLogic.levelImageName(for: friend.level))
                .resizable()
                .frame(width: 34, height: 34)
        }
        .padding()
        .background(Color.fGray)
        .cornerRadius(12)
    }
}

#Preview {
    FriendsView()
}
