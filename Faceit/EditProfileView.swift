//
//  EditProfileView.swift
//  Faceit
//
//  Created by Bakdaulet Yeskermes on 12.04.2026.
//

import SwiftUI

struct EditProfileView: View {
    @Environment(\.dismiss) private var dismiss
    
    @State private var showAppearance = true
    @State private var showSocials = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                header
                appearanceSection
                socialsSection
            }
            .padding()
        }
        .background(Color.black.ignoresSafeArea())
        .navigationBarBackButtonHidden(true)
    }
}

extension EditProfileView {
    var header: some View {
        HStack {
            
            Button {
                dismiss()
            } label: {
                Image(systemName: "chevron.left")
                    .foregroundColor(.white)
                    .font(.system(size: 18, weight: .semibold))
            }
            .buttonStyle(.plain)
            
            Text("Edit Profile")
                .foregroundColor(.white)
                .font(.custom("Play-Bold", size: 24))
            
            Spacer()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

extension EditProfileView {
    var appearanceSection: some View {
        VStack(spacing: 30) {
            
            SectionHeader(
                title: "Внешний вид профиля",
                subtitle: "Настройте то, как ваш профиль выглядит и отображается у других",
                isOpen: $showAppearance
            )
            .font(.custom("Play-Bold", size: 18))
            Divider().background(Color.gray)
            
            if showAppearance {
                VStack(alignment: .leading, spacing: 20) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Никнейм")
                            .foregroundColor(.white)
                            .font(.custom("Play-Bold", size: 18))
                        
                        Text("-bbaxa")
                            .foregroundColor(.gray)
                            .font(.custom("Play-Regular", size: 14))
                        Text("Твой никнейм можно изменить здесь бесплатно при наличии Премиум-подписки или приобрести в Магазине")
                            .foregroundColor(.gray)
                            .font(.custom("Play-Regular", size: 12))
                    }
                    
                    Divider().background(Color.gray)
                    
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Страна")
                                .foregroundColor(.white)
                                .font(.custom("Play-Bold", size: 18))
                            
                            Text("Казахстан")
                                .foregroundColor(.gray)
                                .font(.custom("Play-Regular", size: 14))
                        }
                        
                        Spacer()
                        
                        Button("ИЗМЕНИТЬ") {}
                            .foregroundColor(.fOrange)
                            .font(.custom("Play-Bold", size: 14))
                    }
                    
                    Divider().background(Color.gray)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Аватар")
                            .foregroundColor(.white)
                            .font(.custom("Play-Bold", size: 18))
                        
                        HStack {
                            Image("avatar")
                                .resizable()
                                .frame(width: 70, height: 70)
                                .cornerRadius(35)
                            
                            Spacer()
                            
                            VStack(alignment: .trailing, spacing: 4){
                                Button("ИЗМЕНИТЬ") {}
                                    .buttonStyle(CustomButton())
                                    .font(.custom("Play-Bold", size: 16))
                                
                                Text("JPEG, PNG или SVG до 5 МБ.")
                                    .foregroundColor(.gray)
                                    .font(.custom("Play-Regular", size: 14))
                            }
                        }
                    }
                    
                    Divider().background(Color.gray)
                    
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Avatar frame")
                                .foregroundColor(.white)
                                .font(.custom("Play-Bold", size: 18))
                            
                            Text("Рамка не выбрана")
                                .foregroundColor(.gray)
                                .font(.custom("Play-Regular", size: 14))
                        }
                        
                        Spacer()
                        
                        Button("ОБЗОР") {}
                            .buttonStyle(CustomButton())
                            .font(.custom("Play-Bold", size: 16))
                    }
                    
                    Divider().background(Color.gray)
                    
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Карточка профиля")
                                .foregroundColor(.white)
                                .font(.custom("Play-Bold", size: 18))
                            
                            Text("Не выбрана")
                                .foregroundColor(.gray)
                                .font(.custom("Play-Regular", size: 14))
                        }
                        
                        Spacer()
                        
                        Button("ОБЗОР") {}
                            .buttonStyle(CustomButton())
                            .font(.custom("Play-Bold", size: 16))
                    }
                    
                    Divider().background(Color.gray)
                    Spacer()
                }
            }
        }
    }
}

extension EditProfileView {
    var socialsSection: some View {
        VStack(spacing: 30) {
            
            SectionHeader(
                title: "Соцсети",
                subtitle: "Расскажите о себе и где вас найти",
                isOpen: $showSocials
            )
            .font(.custom("Play-Bold", size: 18))
            Divider().background(Color.gray)
            
            if showSocials {
                VStack(spacing: 12) {
                    SocialRow(title: "Сайт")
                    SocialRow(title: "Twitter")
                    SocialRow(title: "YouTube")
                    SocialRow(title: "TikTok")
                    SocialRow(title: "Instagram")
                }
                .font(.custom("Play-Bold", size: 18))
            }
        }
    }
}

struct SectionHeader: View {
    let title: String
    var subtitle: String? = nil
    @Binding var isOpen: Bool
    
    var body: some View {
        Button {
            withAnimation(.easeInOut) {
                isOpen.toggle()
            }
        } label: {
            VStack(alignment: .leading, spacing: 4) {
                
                HStack {
                    Text(title)
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Image(systemName: isOpen ? "chevron.up" : "chevron.down")
                        .foregroundColor(.gray)
                }
                
                if let subtitle {
                    Text(subtitle)
                        .foregroundColor(.gray)
                        .font(.custom("Play-Regular", size: 14))
                        .frame(maxWidth: 300, alignment: .leading)
                        .multilineTextAlignment(.leading)
                }
            }

        }
    }
}

struct CustomButton: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundColor(.white)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(Color.white.opacity(configuration.isPressed ? 0.15 : 0.08))
            .cornerRadius(8)
    }
}

struct SocialRow: View {
    let title: String
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .foregroundColor(.white)
                
                Text("Не задано")
                    .foregroundColor(.gray)
                    .font(.custom("Play-Regular", size: 14))
            }
            
            Spacer()
            
            Button("Добавить") {}
                .foregroundColor(.fOrange)
        }
    }
}

#Preview {
    EditProfileView()
}
