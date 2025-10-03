//
//  ContentView.swift
//  414
//
//  Created by Abeer Alshabrami on 9/30/25.
//

import SwiftUI
import SDWebImageSwiftUI

// MARK: - Model & Data
struct Avatar: Identifiable, Equatable {
    let id: Int
    let name: String
    let imageName: String
}

let allAvatars: [Avatar] = [
    .init(id: 1, name: "Hijab",     imageName: "girl 1"),
    .init(id: 2, name: "Ghost",     imageName: "girl 2"),
    .init(id: 3, name: "Pink",      imageName: "girl 3"),
    .init(id: 4, name: "Pigtails",  imageName: "girl 4"),
    .init(id: 5, name: "Thobe",     imageName: "boy 1"),
    .init(id: 6, name: "Muscles",   imageName: "boy 2"),
]

// MARK: - Colors
let brandGreen   = Color(red: 0.12, green: 0.45, blue: 0.28)
let customGreen  = Color(hex: "#226D58")
let paperBG      = Color(red: 0.95, green: 0.93, blue: 0.87)
let cardBG       = Color.white.opacity(0.88)
let bubblePink   = Color(red: 0.96, green: 0.78, blue: 0.860)
// MARK: - Components
struct AvatarItemView: View {
    let avatar: Avatar
    let isSelected: Bool

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 18).fill(cardBG)
            Image(avatar.imageName)
                .resizable()
                .scaledToFit()
                .padding(10)
        }
        .frame(height: 96)
        .overlay(
            RoundedRectangle(cornerRadius: 18)
                .stroke(isSelected ? brandGreen : .clear, lineWidth: 3)
        )
        .shadow(color: .black.opacity(isSelected ? 0.12 : 0.04), radius: 8, x: 0, y: 4)
        .animation(.easeInOut(duration: 0.15), value: isSelected)
    }
}

// MARK: - Main Content
struct ContentView: View {
    @State private var name: String = ""
    @State private var selected: Avatar? = nil

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 14), count: 3)

    private var canContinue: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && selected != nil
    }

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottomTrailing) {
                paperBG.ignoresSafeArea()

                VStack(spacing: 15) {

                    ZStack(alignment: .topTrailing) {
                        Text("Welcome!")
                            .font(.system(size: 46, weight: .heavy, design: .rounded))
                            .foregroundStyle(customGreen)
                            .fixedSize()

                        AnimatedImage(name: "spr.gif", isAnimating: .constant(true))
                            .resizable()
                            .scaledToFit()
                            .frame(width: 90, height: 100)
                            .offset(x: 60, y: -19)
                            .allowsHitTesting(false)
                    }
                    .padding(.top, 1)
                  
                    VStack(spacing: 9) {
                        Text("Start your learning")
                            .font(.system(size: 19, weight: .semibold))
                            .foregroundStyle(.primary)

                        HStack(spacing: 7) {
                            Text("journey with")
                                .font(.system(size: 19, weight: .semibold))
                                .foregroundStyle(.primary)

                            Image("pixi")
                                .resizable()
                                .scaledToFit()
                                .frame(height: 34)
                        }
                    }

                    
                    VStack(spacing: 13) {
                        Text("Enter Your Name")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(.secondary)

                        TextField("Placeholder", text: $name)
                            .textInputAutocapitalization(.words)
                            .disableAutocorrection(true)
                            .multilineTextAlignment(.center)
                            .frame(width: 320, height: 44)
                            .background(
                                RoundedRectangle(cornerRadius: 12).fill(cardBG)
                            )
                    }

                
                    Text("Pick a Character")
                        .font(.system(size: 26, weight: .heavy))
                        .foregroundStyle(customGreen)
                        .padding(.top, 40)

                    LazyVGrid(columns: columns, spacing: 14) {
                        ForEach(allAvatars) { avatar in
                            Button { selected = avatar } label: {
                                AvatarItemView(avatar: avatar, isSelected: selected == avatar)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, 18)

                    Spacer(minLength: 0)
                }

                      ZStack(alignment: .bottomTrailing) {
                    HStack(spacing: 10) {
                        Text("Let’s begin")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundStyle(customGreen)

                        ZStack {
                            Circle()
                                .fill(bubblePink)
                                .frame(width: 40, height: 40)
                                .shadow(color: .black.opacity(0.10), radius: 8, x: 0, y: 4)

                            Image(systemName: "arrow.right")
                                .font(.system(size: 15, weight: .bold))
                                .foregroundStyle(customGreen)
                        }
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)
                    .background(
                        NavigationLink("", destination: HomeView(name: name, avatar: selected))
                            .opacity(0)
                    )
                    .opacity(canContinue ? 1 : 0.35)
                    .disabled(!canContinue)

                    if UIImage(named: "start_avatar") != nil {
                        Image("start_avatar")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 30)
                            .offset(x: -19, y: -41)
                    }
                }
                .padding(.trailing, 18)
                .padding(.bottom, 18)
            }
            .navigationBarHidden(true)
        }
    }
}

// MARK: - Home View
struct HomeView: View {
    let name: String
    let avatar: Avatar?

    var body: some View {
        VStack(spacing: 16) {
            if let avatar {
                Image(avatar.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 120, height: 120)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
            }
            Text("Welcome, \(name)!")
                .font(.title.bold())
            Text("This is your home screen.")
                .foregroundStyle(.secondary)
        }
        .padding()
        .background(paperBG.ignoresSafeArea())
    }
}

#Preview {
    ContentView()
}
