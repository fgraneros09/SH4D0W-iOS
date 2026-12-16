
import SwiftUI

@main
struct SH4D0WApp: App {
    var body: some Scene {
        WindowGroup {
            MainView()
                .preferredColorScheme(.dark)
        }
    }
}

struct MainView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Inicio", systemImage: "house.fill")
                }

            CipherView()
                .tabItem {
                    Label("Cifrar", systemImage: "lock.fill")
                }

            FavoritesView()
                .tabItem {
                    Label("Favoritos", systemImage: "star.fill")
                }

            ChatsView()
                .tabItem {
                    Label("Chats", systemImage: "message.fill")
                }
        }
        .tint(Color.red)
    }
}

struct HomeView: View {
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 20) {
                Spacer()

                Text("S")
                    .font(.system(size: 90, weight: .black))
                    .foregroundColor(.red)

                Text("SH4D0W")
                    .font(.system(size: 34, weight: .black))
                    .tracking(7)

                Text("PRIVATE MESSENGER")
                    .font(.system(size: 11, weight: .medium))
                    .tracking(5)
                    .foregroundColor(.gray)

                Spacer()

                Text("YOUR PRIVACY. YOUR CONTROL.")
                    .font(.system(size: 10))
                    .tracking(2)
                    .foregroundColor(.gray)

                Spacer().frame(height: 25)
            }
        }
    }
}

struct CipherView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("CIFRADO")
                    .font(.largeTitle.bold())
                    .foregroundColor(.red)

                Text("Próximamente: herramientas de cifrado y descifrado.")
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)

                Spacer()
            }
            .padding()
            .background(Color.black)
            .navigationTitle("SH4D0W")
        }
    }
}

struct FavoritesView: View {
    var body: some View {
        NavigationStack {
            Text("Todavía no hay favoritos")
                .foregroundColor(.gray)
                .navigationTitle("Favoritos")
                .background(Color.black)
        }
    }
}

struct ChatsView: View {
    var body: some View {
        NavigationStack {
            Text("Tus conversaciones aparecerán aquí")
                .foregroundColor(.gray)
                .navigationTitle("Chats")
                .background(Color.black)
        }
    }
}
