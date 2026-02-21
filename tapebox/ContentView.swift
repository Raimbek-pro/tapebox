//
//  ContentView.swift
//  tapebox
//
//  Created by Райымбек Омаров on 21.02.2026.
//

import SwiftUI


struct FavoriteItem : Identifiable{
    let id = UUID()
    let title : String
    let subtitle : String
    let emoji : String
}

struct ContentView: View {
    
   
    @State private  var horrorMovies : [FavoriteItem] = [
        FavoriteItem(title: "Gonjiam Haunted Asylum", subtitle: "Gang goes to abandoded hospital ", emoji: "👻") ,
        FavoriteItem(title: "Shining", subtitle: "Jack with family stays in the hotel for winter", emoji: "🏚️"),
        FavoriteItem(title: "The Conjuring", subtitle: "family moves to a new house and faces with terror", emoji: "👧"),
        FavoriteItem(title: "Sinister", subtitle: "Writer finds disturbing home videos in his new house", emoji: "🎥"),
        FavoriteItem(title: "The Exorcist", subtitle: "Priests try to save a possessed girl", emoji: "✝️"),
        FavoriteItem(title: "The Descent", subtitle: "Cave explorers encounter creatures underground", emoji: "🕳️"),
        FavoriteItem(title: "REC", subtitle: "TV reporter trapped in quarantined building with infected residents", emoji: "📹"),
        FavoriteItem(title: "It", subtitle: "Kids in Derry face a shape-shifting clown called Pennywise", emoji: "🎈"),
        FavoriteItem(title: "Eden Lake", subtitle: "Couple’s romantic getaway turns into brutal nightmare", emoji: "🏕️"),
        FavoriteItem(title: "The Ring", subtitle: "Cursed videotape kills viewers in seven days", emoji: "📼")
        
                            
    ]
    
   
    @State private var psychologicalMovies: [FavoriteItem] = [
        FavoriteItem(title: "Fight Club", subtitle: "Insomniac forms underground fight club with mysterious stranger", emoji: "🥊"),
        FavoriteItem(title: "Black Swan", subtitle: "Ballerina slowly loses grip on reality", emoji: "🩰"),
        FavoriteItem(title: "Prisoners", subtitle: "Father takes extreme measures to find missing daughter", emoji: "🔍"),
        FavoriteItem(title: "Shutter Island", subtitle: "Detective investigates asylum on remote island", emoji: "🏝️"),
        FavoriteItem(title: "Nightcrawler", subtitle: "Man dives into dark world of crime journalism", emoji: "📸")
    ]
    
    
    
    @State private var sciFiMovies: [FavoriteItem] = [
        FavoriteItem(title: "Interstellar", subtitle: "Astronauts travel through wormhole to save humanity", emoji: "🚀"),
        FavoriteItem(title: "Blade Runner 2049", subtitle: "Officer uncovers secret that could change society", emoji: "🌆"),
        FavoriteItem(title: "Inception", subtitle: "Thieves enter dreams to steal secrets", emoji: "🌀"),
        FavoriteItem(title: "Arrival", subtitle: "Linguist communicates with alien visitors", emoji: "👽"),
        FavoriteItem(title: "The Matrix", subtitle: "Hacker discovers reality is a simulation", emoji: "💊")
    ]
    
    
    @State private var actionMovies: [FavoriteItem] = [
        FavoriteItem(title: "John Wick", subtitle: "Legendary hitman seeks revenge", emoji: "🔫"),
        FavoriteItem(title: "Mad Max: Fury Road", subtitle: "High-speed desert survival chase", emoji: "🚗"),
        FavoriteItem(title: "The Dark Knight", subtitle: "Batman faces chaotic criminal mastermind", emoji: "🦇"),
        FavoriteItem(title: "Gladiator", subtitle: "General becomes gladiator to seek revenge", emoji: "⚔️"),
        FavoriteItem(title: "Mission: Impossible – Fallout", subtitle: "Agent races to prevent global disaster", emoji: "💣")
    ]
    
    
    @State private var dramaMovies: [FavoriteItem] = [
        FavoriteItem(title: "The Shawshank Redemption", subtitle: "Man finds hope in prison", emoji: "🔓"),
        FavoriteItem(title: "Whiplash", subtitle: "Drummer pushed to his limits by strict teacher", emoji: "🥁"),
        FavoriteItem(title: "The Pursuit of Happyness", subtitle: "Father struggles to build better life for son", emoji: "👔"),
        FavoriteItem(title: "Manchester by the Sea", subtitle: "Man confronts painful past tragedy", emoji: "🌊"),
        FavoriteItem(title: "La La Land", subtitle: "Dreamers chase love and ambition in LA", emoji: "🎹")
    ]
    
    
    @State private var thrillerMovies: [FavoriteItem] = [
        FavoriteItem(title: "Se7en", subtitle: "Detectives hunt serial killer using seven deadly sins", emoji: "📦"),
        FavoriteItem(title: "Gone Girl", subtitle: "Man becomes suspect in wife’s disappearance", emoji: "📰"),
        FavoriteItem(title: "The Silence of the Lambs", subtitle: "FBI trainee consults imprisoned serial killer", emoji: "🦋"),
        FavoriteItem(title: "Zodiac", subtitle: "Journalists obsess over elusive killer", emoji: "🔎"),
        FavoriteItem(title: "No Country for Old Men", subtitle: "Hunter chased by relentless assassin", emoji: "💼")
    ]
    

    
    var body: some View {
   
        
        var movies :[[FavoriteItem]]  = [horrorMovies ,psychologicalMovies, sciFiMovies, actionMovies,dramaMovies  , thrillerMovies]
        
        ScrollView{
            LazyVStack(alignment: .leading){
                
                
                
                Text("Horror")
                    .font(.largeTitle)
                    .padding(20)
                ForEach(horrorMovies){ movie in
                    row(fav: movie)
                }
                
                
                Text("Psychological")
                    .font(.largeTitle)
                    .padding(20)
                ForEach(psychologicalMovies){ movie in
                    row(fav: movie)

                }
                
                Text("sciFiMovies")
                    .font(.largeTitle)
                    .padding(20)
                ForEach(sciFiMovies){ movie in
                    row(fav: movie)

                }
                
                
                Text("ActionMovies")
                    .font(.largeTitle)
                    .padding(20)
                ForEach(actionMovies){ movie in
                    row(fav: movie)

                }
                
                
                Text("drama Movies")
                    .font(.largeTitle)
                    .padding(20)
                ForEach(dramaMovies){ movie in
                    row(fav: movie)

                }
                
                
                Text("thriller movies")
                    .font(.largeTitle)
                    .padding(20)
                ForEach(thrillerMovies){ movie in
                    row(fav: movie)

                }
                
                
            }
        }
    }
}



func row(fav : FavoriteItem) -> some View{
    var RowView :  some View {
       
        VStack(alignment: .leading){
            HStack{
              
                Text(fav.emoji)
                Text(fav.title)
            }
            

            Text(fav.subtitle)
              

            Divider()
                .padding()
        }
        .padding(.horizontal,20)
     
    
       
      
    }
    return RowView
}


#Preview {
    ContentView()
}
