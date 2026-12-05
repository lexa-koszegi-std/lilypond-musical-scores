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
          \key c \rast
          \time 6/8
          \tempo 4. = 60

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
          c8[ d8 ] eqf!4\prall eqf!8 g4 f4\prall eqf!8[ d8 c8 d8] eqf!4\fermata r4.

          c8[ d8 ] eqf4.\fermata r4.

          c8[ d16 eqf!16]

          f4. r4.

          eqf!8[ d8 ] eqf4.\fermata\prall

          r2.

          c8([ d8 eqf!8]) f2.\prall

          eqf!16[ f8 ] g2

          r4 \bar "|" 
          \break

          g8[ g8 f8 g8] a16[ bf16 ] a4.

          a16[ a16 ] bf8[ a8 g8~ ]

          g4. f8[ eqf!8] 

          \mark \markup \fill-line {
            \null
            \tiny \italic "Taqsim continues — to be continued"
          }          
          
          % Taqsim 12
          r2. %|

          % Taqsim 13–16 not yet composed

          \cadenzaOff
          \bar "||"
          \break
        }
      }
    %   \new Voice = "melody" {
    %     \relative c' {
    %       \key c \rast
    %       \undo \omit Staff.TimeSignature
    %       \time 6/8
    %       \tempo 4. = 60

    %       % Metered melody begins
    %       % Bar 1
    %       c8[ d8 eqf!8~ ] eqf4.  \bar "|"

    %       % Bar 2
    %       c8([ d16 eqf!16 ]) f4. \bar "|"

    %       % Bar 3
    %       f4. eqf!8[ d8 eqf8~\prall ] \bar "|"

    %       % Bar 4
    %       eqf!8[ d8 ] eqf8~\prall eqf4. \bar "|"
    %       \break

    %       % Bar 5
    %       c8([ d8 eqf!8]) f4.~\prall \bar "|"

    %       % Bar 6
    %       f4. eqf!16 eqf16 f8 g8~ \bar "|"

    %       % Bar 7
    %       g4. g4 r8 \bar "|"

    %       % Bar 8
    %       g8 g8 f8 g8 a16 bf16 a8~ \bar "|"
    %       \break


    %       % Bar 9
    %       a4. a16 a16 bf8 a8 g8~ \bar "|"

    %       % Bar 10
    %       g4. r4. \bar "|"

    %       % Bar 11
    %       s2. \bar "|"

    %       % Bar 12
    %       s2. \bar "|" 
    %       \break

    %        % Bar 13
    %       s2. \bar "|"          

    %        % Bar 14
    %       s2. \bar "|"           

    %        % Bar 15
    %       s2. \bar "|"           

    %        % Bar 16
    %       s2. \bar "|"    

    %     }
    %   }
    % }

    % \new Lyrics \lyricsto "melody" {
    % % Add the syllables here, separated by spaces.

    % % System 1
    % El a- don al- kol ha- ma- a- sim
      
    %   % System 2
    %   Ant hu mal- ka me- lekh mal- kha- ya

    %   % System 3
    %   ՙO- va- dei ge- vur- takh we- tim- ha- ya
      
    %   % System 4
    %   She- far- ko- da- mai le- ha- ha- wa- ya

    %   %System 5
    %   Yah ri- bon ʿa- lam we ʿal- ma- ya
      
    %   % System 2
    %   Ant hu mal- ka me- lekh mal- kha- ya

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