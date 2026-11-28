import SwiftUI

struct DetailPokemonView: View {
    let pokem: Pokemon
    @Environment(\.dismiss) private var dismiss

    private var mainColor: Color {
        pokem.types.first?.bgColor ?? .gray
    }

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [mainColor.mix(with: .black, by: 0.3),
                         mainColor.mix(with: .black, by: 0.5)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 0) {

                
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(width: 40, height: 40)
                }
                .padding(.horizontal)

                
                Text(pokem.nom)
                    .font(.largeTitle)
                    .bold()
                    .foregroundStyle(.white)
                    .padding(.horizontal)
                    .padding(.top, 8)

                HStack {
                    ForEach(pokem.types) { type in
                        typeBadge(type)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 8)

                Spacer()

                
                AsyncImage(url: URL(string: pokem.img)) { image in
                    image
                        .resizable()
                        .scaledToFit()
                } placeholder: {
                    ProgressView()
                }
                .frame(width: 250, height: 250)
                .shadow(radius: 20)
                .frame(maxWidth: .infinity)

                Spacer()

                infoPanel
            }
        }
    }


    private var infoPanel: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("À propos")
                .font(.title3)
                .bold()

            HStack {
                Text("Types:").bold()
                ForEach(pokem.types) { type in
                    typeBadge(type)
                }
            }

            HStack(spacing: 30) {
                HStack {
                    Text("Taille:").bold()
                    Text("\(pokem.height) cm")
                }
                HStack {
                    Text("Poids:").bold()
                    Text("\(pokem.weight, specifier: "%.1f") kg")
                }
            }

            Text("Description:")
                .bold()
            Text(pokem.des)
                .font(.title3)
        }
        .foregroundStyle(.white)
        .padding(24)
        .frame(maxWidth: .infinity, minHeight: 380, alignment: .topLeading)
        .background {
            UnevenRoundedRectangle(topLeadingRadius: 32, topTrailingRadius: 32)
                .fill(Color(red: 0.08, green: 0.10, blue: 0.14))
                .ignoresSafeArea(edges: .bottom)
        }
    }

    private func typeBadge(_ type: PokeType) -> some View {
        Text(type.rawValue)
            .font(.subheadline)
            .bold()
            .foregroundStyle(.white)
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(type.bgColor, in: RoundedRectangle(cornerRadius: 6))
    }
}

#Preview {
    DetailPokemonView(pokem: allPokemon[1])
}
