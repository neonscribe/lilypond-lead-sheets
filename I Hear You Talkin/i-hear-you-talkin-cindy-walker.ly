\version "2.26.0"
% automatically converted by musicxml2ly from i-hear-you-talkin-cindy-walker.mxl
\pointAndClickOff

%% additional definitions required by the score:
#(define-markup-command (square layout props arg)
   (markup?)
   (let* ((stil (interpret-markup layout props arg))
          (x-size (interval-length (ly:stencil-extent stil X)))
          (y-size (interval-length (ly:stencil-extent stil Y)))
          (axis (if (> x-size y-size) Y X)))
     (interpret-markup
      layout props
      #{
        \markup \box \with-dimension-from #axis \rotate #90 #arg #arg
      #})))

D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  poet = \markup \normal-text \normalsize \fontsize #2.120 "B♭ Instrument"
  title = \markup \normal-text \normalsize \fontsize #8.120 "I Hear You Talkin'"
  composer = \markup \normal-text \normalsize "Cindy Walker"
  copyright = \markup \normal-text \normalsize \fontsize #-1.705 "1944"
  "work-title" = "I Hear You Talkin'"
  "id: copyright" = "1944"
  "id: composer" = "Cindy Walker"
  "id: arranger" = "2025 Swing Jam Book"
  "id: software" = "MuseScore Studio 4.7.8"
  "id: encoding-date" = "2026-12-20"
  "id: source" = "http://musescore.com/user/29274081/scores/32317985"
}
#(set-global-staff-size 22.193149606299215)
\paper {
  paper-width = 21.01\cm
  paper-height = 29.69\cm
  top-margin = 1.0\cm
  bottom-margin = 1.0\cm
  left-margin = 1.0\cm
  right-margin = 1.0\cm
  indent = 1.62\cm
}
\layout {
  \context {
    \Staff
    printKeyCancellation = ##f
  }
  \context {
    \Score
    autoBeaming = ##f
  }
}
PartPOneVoiceOne = \relative e'' {
  \clef "treble" \numericTimeSignature \time 4/4 \key c \major \transposition
  bes \partial 4. \tweak direction #UP \tempo \markup \normal-text \concat {
    \normal-text \smaller { \fontsize #-2 \rhythm { 4 } \char ##x2009 = \char
      ##x2009 120 } } \D e8 [ ^\markup \fontsize #-0.115 \bold Swing \D e8 \D g8
  ] \bar "||"
  \tweak direction #UP \mark \markup \square \fontsize #1.219 \bold A \D e8 \D c4.
  \D c2 | % 1
  \D c8 \D c4 \D es4. \D es8 [ \D es8 ] | % 2
  \D c4 -. \D c4 -. \D c8 -. \U a4. | % 3
  \D es'4 \D c8 \U g2 r8 \break | % 4
  r8 \D e'4. \D c8 \U g4 \D c8 | % 5
  \D es4 \D es8 [ \D c8 ] r4 \D es8 [ \D c8 ] | % 6
  \D es8 \D c4 \D c8 \D g'8 [ \D f8 \D es8 \D c8 ~ ] | % 7
  \D c4. r8 r8 \D e8 [ \D e8 \D g8 ] \break | % 8
  \tweak direction #UP \mark \markup \square \fontsize #1.219 \bold A \D e8 \D c4.
  \D c2 | % 9

  \barNumberCheck #10
  \D c8 \D c4 \D es4. \D es8 [ \D es8 ] | % 10
  \D c4 \D c4 \D c8 \U a4. | % 11
  \D es'4 \D c8 \U g2 r8 \break | % 12
  r8 \D e'4. \D c8 \U g4. | % 13
  \D es'4 \D es8 [ \D c8 ] r4 \D es8 [ \D c8 ] | % 14
  \D es8 \D c4 \D c8 \D g'8 [ \D f8 \D es8 \D c8 ~ ] | % 15
  \D c2. r4 \break | % 16
  \tweak direction #UP \mark \markup \square \fontsize #1.219 \bold B r8 \D e8 [
  \D e8 \D cis8 ] \D e4 \D cis4 ~ | % 17
  \D cis8 \D e4 \D cis!8 \D b2 | % 18
  r8 \D e8 [ \D e8 \D cis8 ] \D e8 ~ \D e4 \D cis8 | % 19

  \barNumberCheck #20
  \D e4 \D cis8 \U a4 ~ \U a4 r8 \break | % 20
  r8 \D d8 [ \D d8 \D b8 ] \D d4 \D b4 | % 21
  \D d4 \D b8 \D d4. r8 \D e8 | % 22
  \D d2 \D d4 \D c4 | % 23
  \D es4 \D c8 [ \D d8 ] r8 \D e8 [ \D e8 \D g8 ] \break | % 24
  \tweak direction #UP \mark \markup \square \fontsize #1.219 \bold A \D e8 \D c4.
  \D c2 | % 25
  \D c8 \D c4 \D es4. \D es8 [ \D es8 ] | % 26
  \D c4 -. \D c4 -. \D c8 -. \U a4. | % 27
  \D es'4 \D c8 \U g2 r8 \break | % 28
  r8 \D e'4. \D c8 \U g4 \D c8 | % 29

  \barNumberCheck #30
  \D es4 \D es8 [ \D c8 ] r4 \D es8 [ \D c8 ] | % 30
  \D es8 \D c4 \D c8 \D g'8 [ \D f8 \D es8 \D c8 ~ ] | % 31
  \D c2 r2 \bar "|."
}

PartPOneVoiceOneChords = \chordmode {
  \partial 4. s8 s8 s8 \bar "||"
  c8:6 s4. a2:m7 | % 1
  f8:7 s4 g4.:7.5+ s8 s8 | % 2
  c4:6 s4 a8:m s4. | % 3
  d4:m7 s8 g2:7 s8 | % 4
  c8:6 s4. a8:m7 s4 s8 | % 5
  f4 s8 s8 s4 s8 s8 | % 6
  as8:7 s4 s8 g8:7 s8 s8 s8 | % 7
  c4.:6 s8 g8:7 s8 s8 s8 | % 8
  c8:6 s4. a2:m7 | % 9

  \barNumberCheck #10
  f8:7 s4 g4.:7.5+ s8 s8 | % 10
  c4:6 s4 a8:m s4. | % 11
  d4:m7 s8 g2:7 s8 | % 12
  c8:6 s4. a8:m7 s4. | % 13
  f4 s8 s8 s4 s8 s8 | % 14
  as8:7 s4 s8 g8:7 s8 s8 s8 | % 15
  c2.:6 s4 | % 16
  e8:7 s8 s8 s8 s4 s4 | % 17
  e8:7 s4 s8 s2 | % 18
  a8:7 s8 s8 s8 s8 s4 s8 | % 19

  \barNumberCheck #20
  a4:7 s8 s4 s4 s8 | % 20
  d8:7 s8 s8 s8 s4 s4 | % 21
  d4:7 s8 s4. s8 s8 | % 22
  g2:7 a4:m s4 | % 23
  b4:dim s8 s8 g8:7 s8 s8 s8 | % 24
  c8:6 s4. a2:m7 | % 25
  f8:7 s4 g4.:7.5+ s8 s8 | % 26
  c4:6 s4 a8:m s4. | % 27
  d4:m7 s8 g2:7 s8 | % 28
  c8:6 s4. a8:m7 s4 s8 | % 29

  \barNumberCheck #30
  f4 s8 s8 s4 s8 s8 | % 30
  as8:7 s4 s8 g8:7 s8 s8 s8 | % 31
  c2:6 g2:7 \bar "|."
}

PartPOneVoiceOneLyricsOne = \lyricmode {
  \set ignoreMelismata = ##t
  \set includeGraceNotes = ##t
  I hear you tal -- "kin'." "Oh," yes I "do," but your talk talk tal -- "kin'"
  "don't" ring true "I'm" list -- "'nin'" po -- lite -- "ly," "too," but I
  "don't" "b'lieve" -- a word __ \skip1 you "say." __ \skip1 I hear you tal --
  "kin'." "Oh," tel -- "lin'" "lies." I can see it in your great big "eyes." I
  hear you tal -- "kin'" wise but I "don't" "b'lieve" -- a word __ \skip1 you
  "say." __ \skip1 You say that "I'm" your __ \skip1 ho -- ney "love." And that
  "I'm" all __ \skip1 "you're" thin -- "kin'" "of." __ \skip1 I hear you coo --
  ing like a dove but you "ain't" been foo -- "lin'" "me." I hear you tal --
  "kin'." "Oh," yes I "do," but your talk talk tal -- "kin'" "don't" ring true
  "I'm" list -- "'nin'" po -- lite -- "ly," "too," but I "don't" "b'lieve" -- a
  word __ \skip1 you "say." __ \skip1
}


% The score definition
\score {
  <<
    \context ChordNames = "PartPOneVoiceOneChords" {
      \PartPOneVoiceOneChords
    }
    \new Staff = "P1" <<
      \context Staff <<
        \override Staff.BarLine.allow-span-bar = ##f
        \mergeDifferentlyDottedOn
        \mergeDifferentlyHeadedOn
        \context Voice = "PartPOneVoiceOne" {
          \PartPOneVoiceOne
        }
        \new Lyrics \lyricsto "PartPOneVoiceOne" {
          \PartPOneVoiceOneLyricsOne
        }
      >>
    >>
  >>
  \layout {}
  % To create MIDI output, uncomment the following line:
  % \midi { \tempo 4 = 120 }
}

