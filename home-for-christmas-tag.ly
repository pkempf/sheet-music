\version "2.26.0"
% automatically converted by musicxml2ly from -
\pointAndClickOff

%% additional definitions required by the score:
D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc

tripletNoBracket =
#(define-music-function (music) (ly:music?)
   #{ \tweak TupletBracket.stencil ##f \tuplet 3/2 { $music } #})

#(define ((bars-per-line-engraver bar-list) context)
  (let* ((working-copy bar-list)
         (total (1+ (car working-copy))))
    `((acknowledgers
       (paper-column-interface
        . ,(lambda (engraver grob source-engraver)
             (let ((internal-bar (ly:context-property context 'internalBarNumber)))
               (if (and (pair? working-copy)
                        (= (remainder internal-bar total) 0)
                        (eq? #t (ly:grob-property grob 'non-musical)))
                   (begin
                     (set! (ly:grob-property grob 'line-break-permission) 'force)
                     (if (null? (cdr working-copy))
                         (set! working-copy bar-list)
                         (begin
                           (set! working-copy (cdr working-copy))))
                           (set! total (+ total (car working-copy))))))))))))


\header {
  title = "I'll Be Home for Christmas (Tag)"
  composer = \markup \normal-text \normalsize \concat { 
    \center-column { "arr. Rasmus Krigström " \vspace #1 }
  }
  subtitle = \markup \normal-text \italic \normalsize \concat {
    \center-column { \fromproperty #'header:dedicatedTo }
  }
  poet = \markup \normal-text \normalsize \concat { \column { "Lyrics by Kim Gannon & Buck Ram " "Music by Walter Kent " }}
  copyright = ""

  tagline = ##f
  version = "1.00"
  updated = "YYYY-MM-DD"
  dedicatedTo = "as sung by Ringmasters on 'Ringmasters III'"
}
#(set-global-staff-size 19)
\paper {
  system-system-spacing.padding = #8
  paper-width = 21.59\cm
  paper-height = 27.94\cm
  top-margin = 0.94\cm
  bottom-margin = 0.94\cm
  left-margin = 0.94\cm
  right-margin = 0.68\cm
  indent = 1.66\cm
  short-indent = 0.3\cm
  max-systems-per-page = 4
  oddHeaderMarkup = \markup \fill-line {
    ""
    \if \should-print-page-number \concat { 
      "v" \fromproperty #'header:version ", page " \fromproperty #'page:page-number-string }
  }
  evenHeaderMarkup = \markup \fill-line {
    \if \should-print-page-number \concat { 
      "v" \fromproperty #'header:version ", page " \fromproperty #'page:page-number-string }
    ""
  }
}
\layout {
  \context {
    \Staff
    printKeyCancellation = ##f
    \override VerticalAxisGroup.staff-staff-spacing.basic-distance = #16
    \override BreathingSign.text = \markup { \musicglyph "scripts.caesura.straight" }
  }
  \context {
    \Score
    autoBeaming = ##f
    \consists #(bars-per-line-engraver '(4))
  }
  \context {
    \Lyrics
    \override LyricText.font-size = #-0.757
    ignoreMelismata = ##t
    includeGraceNotes = ##t
  }
}
TenorNotes = \relative c' {
  \clef "treble" \numericTimeSignature \time 4/4 \key e \major \tweak direction #UP 
  \tempo \markup \normal-text \concat { \normal-text \smaller { \fontsize #-2 \rhythm { 4 } 
  \char ##x2009 = \char ##x2009 60 } } 
  b''4. b8 b8( a4) ais8 | a?4 a4~ a4 gis4( | g4.) g8 g4. g8 | a2( b2) \breathe |
  a4. a8 \once \override NoteColumn.force-hshift = #0.8 e4.^\markup \small "x" fis8 | 
  b2 b4. \breathe b8 | a4 a4 gis a4 | 
  cis8^\markup \italic "rit." [( e,8^\markup \small "x" cis8^\markup \small "x" b8^\markup \small "x" ] ais4\fermata^\markup \small "x") r4 |
  fis'4^\markup \italic "freely" e4 cis4 e4 | r8^\markup \italic "in tempo, slower" gis8[( fis8 e8)] r8 e8( d!4) | 
  r8 a8[( c8 a8] g2\fermata) | 
  \fine
}

TenorLyricChunkOne = \lyricmode {
}

LeadNotes = \relative c' {
  \clef "treble" \numericTimeSignature \time 4/4 \key e \major
  e'4. dis8 fis4. e8 | b4 b4~ b4 cis4~ | cis4. b8 d4. cis8 | fis1 \breathe |
  fis4. e8 \once \slurUp g8( fis4) e8 | gis2 gis4. \breathe cis,8 | fis4 g4 e4 fis4 | g4( e2) r4 |
  e4 cis4 b4 c4 | r8 e8[( d8 cis8)] r8 c8[( b8 a8)] | r8^\markup \italic "rit."  e4( c8 b2)
  \fine
}

LeadLyricChunkOne = \lyricmode {
  Christ -- mas Eve will find me __ _ where __ _ the love -- light gleams;
  I'll be home __ _ for Christ -- mas, if on -- ly in my dreams __ _
  on -- ly in my hoo __ _ _ hoo __ _ _  hoo __ _ _ _
}

BaritoneNotes = \relative c' {
  \clef "bass" \numericTimeSignature \time 4/4 \key e \major
  b4. b8 cis4( c8) c8 | e4 dis4 ~ dis4 dis4( | b4.) cis8 b4. b8 | cis1 \breathe |
  c4. c8 cis4. cis8 | e2 f4. \breathe f8 | cis4 cis4 c4 dis4 | e8[( cis8 ais!8 gis8]~ gis4) r4 |
  a4 a4 a4 a4 | r8 b4( a8) r8 a8[(gis8 fis8)] | 
  r8 c8[^\markup \small "x"( a8^\markup \small "x" fis8^\markup \small "x"] e2\fermata^\markup \small "x") |
  \fine
}

BariLyricChunkOne = \lyricmode {
}

BassNotes = \relative c {
  \clef "bass" \numericTimeSignature \time 4/4 \key e \major
  e4. e8 g4. g8 | fis4 fis4( f4) f4( | e4.) e8 a,4. a8 | d2( dis2) \breathe |
  e4. a8 ais4. ais8 | b4( d4) cis4. \breathe gis8 | fis4 fis4 a4 c!4 | 
  ais4( gis8 cis,8~ <\tweak NoteHead.font-size #(magnification->font-size 0.7) cis fis,>4\fermata) r8 cis8 |
  fis4 gis4 e4 fis4 | e1 ~ | e1 |
  \fine
}

BassLyricChunkOne = \lyricmode {
  \repeat unfold 30 \skip1 If on -- ly in my dreams __ _
}


%% The score definition
\score {
  \new ChoirStaff <<

    % STAVE 1: Treble Clef for Tenor and Lead
    \context Staff = "staffOne" <<
      \clef treble
      \mergeDifferentlyDottedOn
      \mergeDifferentlyHeadedOn

      \set Staff.instrumentName = \markup {
        \center-column { "Tenor" "Lead" }
      }

      % Voice 1: Tenor
      \context Voice = "Tenor" {
        \voiceOne \TenorNotes
      }
      \new Lyrics \with { 
        alignAboveContext = "staffOne" 
      } \lyricsto "Tenor" {
        \TenorLyricChunkOne
      }

      % Voice 2: Lead
      \context Voice = "Lead" {
        \voiceTwo \LeadNotes
      }
      \new Lyrics \with { 
        alignBelowContext = "staffOne" 
      } \lyricsto "Lead" {
        \LeadLyricChunkOne
      }
    >>

    % STAVE 2: Bass Clef for Baritone and Bass
    \context Staff = "staffTwo" <<
      \clef bass
      \mergeDifferentlyDottedOn
      \mergeDifferentlyHeadedOn

      \set Staff.instrumentName = \markup {
        \center-column { "Bari" "Bass" }
      }

      % Voice 1: Baritone
      \context Voice = "Baritone" {
        \voiceOne \BaritoneNotes
      }
      \new Lyrics \with { 
        alignAboveContext = "staffTwo" 
      } \lyricsto "Baritone" {
        \BariLyricChunkOne
      }

      % Voice 2: Bass
      \context Voice = "Bass" {
        \voiceTwo \BassNotes
      }
      \new Lyrics \lyricsto "Bass" {
        \BassLyricChunkOne
      }
    >>
  >>

  \layout {
    \context {
      \Staff
      \consists "Merge_rests_engraver"
    }
  }
  % To create MIDI output, uncomment the following line:
  % \midi { \tempo 4 = 100 }
}
