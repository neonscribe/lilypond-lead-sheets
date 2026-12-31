%% -*- Mode: LilyPond -*-

songID = "2026-12-20T11:22:54.196236Z"

\include "../Include/lead-sheets.ily"

headerTitle = "Across the Bridge"
headerSubtitle = \subtitle
headerPoet = ""
headerComposer = "Donna Schmidt"
headerCopyright = "© 2026 Jellybean Bernstein"

refrainLyrics = \lyricmode {
}

refrainChords = \chordmode {
  f1:7 bf1:7 f1:7 f1:7
  bf1:7 bf1:7 f1:7 f1:7
  g1:m7 c1:7 f1:7 f1:7
}

refrainKey = f

whatKey = #(or whatKey refrainKey)


refrainMelody = \relative f' {
  \time 4/4
  \key \refrainKey \major
  \clef \whatClef
  \tempoFour "Medium" 120

  \rsq \rsq \rsq \rsq | \rsq \rsq \rsq \rsq | \rsq \rsq \rsq \rsq | \rsq \rsq \rsq \rsq | 
  \xBreak
  \rsq \rsq \rsq \rsq | \rsq \rsq \rsq \rsq | \rsq \rsq \rsq \rsq | \rsq \rsq \rsq \rsq | 
  \xBreak
  \rsq \rsq \rsq \rsq | \rsq \rsq \rsq \rsq | \rsq \rsq \rsq \rsq | \rsq \rsq \rsq \rsq | 

  \bar "|."
}

\include "../Include/chordsonly.ily"
