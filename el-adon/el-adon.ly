\version "2.26.0"

\include "hel-arabic.ly"
\language "english"

\paper {
  indent = 0\mm
  ragged-right = ##f
  ragged-last = ##f
  system-system-spacing.basic-distance = 15
}

\header {
  title = "El Adon"
  % misusing header fields until I can figure out how to code custom ones in Lilypond
  composer = \markup { \fontsize #-2 "Piyyut (author unknown)" }
  piece = \markup { \fontsize #-2 "Music by Lexa Koszegi" }
  poet = \markup { \fontsize #-2 "Maqamat: Sikah, Rast, Nahawand, Nikriz" }
}

\score {
  <<
    \new Staff \with {
      midiInstrument = "oboe"
    } {
      \new Voice = "taqsim" {
        \relative c' {
          \key eqf \sikah
          \time 4/4
          \tempo 2 = 60

          % Portamento line appearance
          \override Glissando.style = #'line
          % \override Glissando.style = #'dashed-line
          % \override Glissando.style = #'trill
          \override Glissando.bound-details.left.padding = #0.5
          \override Glissando.bound-details.right.padding = #0.1

          \omit Staff.TimeSignature
          \cadenzaOn
          \mark \markup \tiny \italic "Taqsim, freely"
          
          % Free-time taqsim intro

          % Jins Sikah
          c8[ d8 ] eqf!4\prall r4 eqf!8 g4 f4\prall eqf!8[ d8 c8 d8] eqf!4\fermata r4.

          c8[ d8 ] eqf4.\fermata r4.

          c8[ d16 eqf!16]

          f4. r4.

          eqf!8[ d8 ] eqf4.\fermata\prall

          r2. \bar "|" 
          \break

          c8([ d8 eqf!8]) f2.\prall

          eqf!16[ f8 ] g2

          r4 \bar "|" 
          \break

          g8[ g8 f8 g8] a16[ bf16 ] a4.

          a16[ a16 ] bf8[ a8 g8~ ]

          g4. f8[ eqf!8] 

          \mark \markup \fill-line {
            \null
            \tiny \italic "Taqsim conclusion yet to be scored"
          }          

          r2.

          % Taqsim conclusion

          \cadenzaOff
          \bar "|"
          \break
        }
      }
      \new Voice = "melody" {
        \relative c' {
          \key c \rast
          \undo \omit Staff.TimeSignature
          \time 4/4
        \set Score.currentBarNumber = #1
          \tempo 4 = 90

          % Metered melody begins
          % Bar 1
          \grace { ds!16( } eqf!4 ) eqf8 eqf4 eqf8[ eqf8 eqf8 ] |

          % Bar 2
          f8[ g8( f8 )] eqf!4 r8 f8[( g8 ]) |

          % Bar 3
          a8 bqf!8 bqf8 bqf8 a4 bqf8 a8 |  
          \break

          % Bar 4
          g8[( a8 ) g8 ] f8[ g8( f8 )] eqf!4 ]

          % Bar 5
          f8[( g8 f8 )] g8[( a8 ) g8 ] bqf!8 c8 | 

          % Bar 6
          c8[( d8 ) eqf!8( ] d8[ c8 d8 )] bf!8 c8\fermata |
          \break

          % Bar 7
          g8 c4 d16 c16 bf!8 c8( a8\prall g8 ) |

          % Bar 8
          g8\prall f8( g8 f8 eqf!8 ) f8( d8 ) c8\fermata | 


          % % Bar 9
          % a4. a16 a16 bf8 a8 g8~ \bar "|"

          % % Bar 10
          % g4. r4. \bar "|"

          % % Bar 11
          % s2. \bar "|"

          % % Bar 12
          % s2. \bar "|" 
          % \break

          %  % Bar 13
          % s2. \bar "|"          

          %  % Bar 14
          % s2. \bar "|"           

          %  % Bar 15
          % s2. \bar "|"           

          %  % Bar 16
          % s2. \bar "|"    

        }
      }
    }

    \new Lyrics \lyricsto "melody" {
    % Add the syllables here, separated by spaces.

    % Verse 1
    El a- don al kol ha- ma- ʿa- sim

    % Verse 2
    ba- ruch u- me- vo- rach be fi kol ha- ne- sha- mah
    
    % Verse 3
    gad- lu we- tu- vo ma- lei o- lam

    % Verse 4
    da- ʿat we- te- vu- nah so-ve- vim ho- do

    }
  >>

  \layout {}
  \midi {}
}

% \markup {
%   \fontsize #-1
%   \column {
%     \vspace #1
%     \justify {
%       STUDENT NOTES: This is draft of an excerpt of the recording starting at 0:41.79 and ending at 1:29.12.
%       I started at this point in order to capture the melody of the basic chorus and the first verse.
%     }
%     \vspace #1
%     \justify {
%       Next steps will be to add staves for the oud accompaniment so I can transcribe the introduction, which is
%       played in a slower, 3-beat rhythm and then switches to a faster 4 beat rhythm oud intro before the the first
%       chorus is sung. 
%     }
%     \vspace #1
%     \justify {
%       Lyrics transcription is my own interpretation of how I heard it sung in Dalal's Judeo-Iraqi pronunciation
%       rather than the more common pronunciations you'd find in most printed sources.
%     }
%     \vspace #1
%     \justify {
%       Code repository: https://github.com/lexa-koszegi-std/lilypond-musical-scores
% %     }
%   }
% }